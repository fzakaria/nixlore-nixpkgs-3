From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Tue, 24 Nov 2026 16:24:52 +0000
Message-ID: <550761.c7137627619@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#issuecomment-7137627619
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124162452.u-rYMdWlj7ZEtnucxgithW6d5MnYSS-1SwJ9Za7p45s@z>

> Also this is probably also relevant for cross compilation of programs using qt, right?

Good question, but since we have no evidence that they need so (e.g `git grep Qt6ShaderTools` is empty), I don't think anyone is willing to create the hook now, for a problem we only speculate someone _might_ encounter in the future.

As for the other 2 remaining review threads, an LLM told me this:

Thread 1 — `qtgrpc.nix`: `protobuf` in both `nativeBuildInputs` and `buildInputs`
```
  ▎ Yes, both are needed, and the two entries are doing genuinely different jobs — protobuf is both a C++
  ▎ library and a code generator here.
  ▎
  ▎ buildInputs (host platform) is what defines the protobuf::libprotobuf / protobuf::libprotoc imported
  ▎ targets. src/protobuf/configure.cmake:58 gates the generators on them:
  ▎ qt_feature("qtprotobufgen" PRIVATE
  ▎     CONDITION TARGET protobuf::libprotoc AND TARGET protobuf::libprotobuf AND
  ▎         TARGET WrapProtoc::WrapProtoc AND TEST_libprotobuf AND TEST_libprotoc)
  ▎ and src/tools/qtprotobufgen/CMakeLists.txt:25 (same in qtgrpcgen) links them:
  ▎     LIBRARIES
  ▎         protobuf::libprotobuf
  ▎         protobuf::libprotoc
  ▎ It can't come via grpc either — nixpkgs' grpc has protobuf in its own buildInputs, not
  ▎ propagatedBuildInputs.
  ▎
  ▎ nativeBuildInputs (build platform) is what provides a runnable protoc, needed for
  ▎ WrapProtoc::WrapProtoc in the same feature condition. This is where the rebase onto qt6.qtModule:
  ▎ enable strictDeps matters. Look at the cross branch of cmake/FindWrapProtoc.cmake:52:
  ▎ if(CMAKE_CROSSCOMPILING)
  ▎     # ... suppress all of them so that a target's bin/protoc cannot be picked
  ▎     list(APPEND __WrapProtoc_find_program_args
  ▎         NO_CMAKE_PATH NO_CMAKE_ENVIRONMENT_PATH NO_CMAKE_FIND_ROOT_PATH)
  ▎ endif()
  ▎ find_program(__WrapProtoc_protoc_imported_location NAMES protoc protoc.exe ...)
  ▎ Upstream deliberately removes the CMAKE_PREFIX_PATH route when cross-compiling, so plain $PATH is the
  ▎ only way left — and with strictDeps = true, $PATH is exactly nativeBuildInputs. Natively
  ▎ CMAKE_CROSSCOMPILING is false and the config-mode lookup finds a runnable protobuf::protoc from
  ▎ buildInputs anyway, which is consistent with the native qtgrpc output being byte-identical before and
  ▎ after this change in the differences tarball.
  ▎
  ▎ So: buildInputs is required in both configurations; nativeBuildInputs is required specifically for
  ▎ cross. Dropping either breaks one of the two. For what it's worth the double listing is a normal
  ▎ pattern for protobuf in nixpkgs — arrow-cpp and frr (with protobufc) do the same.
  ▎
  ▎ One thing worth a glance in the cross log while you're here: the CONFIG-mode branch at
  ▎ FindWrapProtoc.cmake:30 is not guarded by CMAKE_CROSSCOMPILING, so if the target protobuf exports
  ▎ protobuf::protoc it could win before the guarded find_program runs, and WrapProtoc::WrapProtoc would
  ▎ point at an aarch64 binary. Since the cross build reportedly works it evidently doesn't happen, but
  ▎ grepping the configure output for which protoc path got picked would confirm it rather than assume it.
```
Thread 2 — `qtquick3dphysics.nix`: are those `cmakeFlags` what fixes cross?
```
  ▎ Yes, and propagatedBuildInputs structurally cannot replace them — but your instinct that something is
  ▎ off here is right, just about a different flag.
  ▎
  ▎ First, the optional components from CMakeLists.txt:25 are already in the propagated closure, and were
  ▎ before this PR too (this PR doesn't touch qtquick3dphysics' propagatedBuildInputs at all):
  ▎
  ▎ - Gui ← qtbase (direct)
  ▎ - Qml, Quick ← qtdeclarative, via qtquick3d
  ▎ - Quick3D ← qtquick3d (direct)
  ▎
  ▎ So "maybe it will cross build with only the optional components in propagatedBuildInputs" is the
  ▎ status quo, and it didn't cross build. The reason is that each Qt module declares its tool package as
  ▎ a separate dependency. From the installed CMake files:
  ▎
  ▎ Qt6QuickDependencies.cmake:   __qt_Quick_tool_deps  = "Qt6QuickTools;<ver>"
  ▎ Qt6QmlDependencies.cmake:     __qt_Qml_tool_deps    = "Qt6QmlTools;<ver>"
  ▎ Qt6Quick3DDependencies.cmake: __qt_Quick3D_tool_deps = "Qt6Quick3DTools;<ver>"
  ▎ Qt6ShaderToolsDependencies.cmake: __qt_ShaderTools_tool_deps = "Qt6ShaderToolsTools;<ver>"
  ▎
  ▎ and qtbase's QtPublicDependencyHelpers.cmake:78 resolves them like this:
  ▎
  ▎ macro(_qt_internal_find_tool_dependencies target target_dep_list)
  ▎     if(NOT "${${target_dep_list}}" STREQUAL "" AND NOT "${QT_HOST_PATH}" STREQUAL "")
  ▎         list(PREPEND CMAKE_PREFIX_PATH "${QT_HOST_PATH_CMAKE_DIR}" ...)
  ▎ ...
  ▎         if (NOT ${pkg}_FOUND AND NOT QT_ALLOW_MISSING_TOOLS_PACKAGES)
  ▎             set(${CMAKE_FIND_PACKAGE_NAME}_FOUND FALSE)
  ▎
  ▎ Two consequences. The find_package(Qt6QuickTools) is issued unconditionally; QT_HOST_PATH only changes
  ▎ where it looks, and nixpkgs doesn't set it. And if the tool package isn't found, the whole enclosing
  ▎ find_package is marked not found — which is exactly the Could NOT find Qt6Quick (missing:
  ▎ Qt6Quick_DIR) / Failed to find optional Qt component "Quick" pattern the differences tarball showed
  ▎ for qtmqtt and qtremoteobjects. The component being present in propagatedBuildInputs doesn't help,
  ▎ because a cross-built target Qt has no tools to point at.
  ▎
  ▎ That accounts for all three flags, each matching a real edge reachable from OPTIONAL_COMPONENTS ...
  ▎ Quick3D:
  ▎
  ▎ - Qt6Quick3DTools_DIR ← Qt6Quick3D's own tool dep
  ▎ - Qt6QuickTools_DIR ← Qt6Quick (and Qt6Quick3D depends on Qt6Quick)
  ▎ - Qt6ShaderToolsTools_DIR ← Qt6ShaderTools, reached via __qt_Quick3DRuntimeRender_target_deps, which
  ▎ lists Qt6ShaderTools; note qtquick3dphysics has no shaders of its own, so this one is purely to let
  ▎ find_package(Qt6Quick3D) succeed
  ▎
  ▎ The gap: Qt6Qml also declares Qt6QmlTools, and qtquick3dphysics does not pass -DQt6QmlTools_DIR —
  ▎ while qtquick3d.nix has that exact line present but commented out, with no explanation.
  ▎ qtquick3dphysics has two QML modules (qt_internal_add_qml_module(Quick3DPhysics) and
  ▎ Quick3DPhysicsHelpers), which need qmlcachegen / qmltyperegistrar from Qt6QmlTools. So either
  ▎ Qt6QmlTools resolves without a hint — in which case the same should be re-checked for the other three
  ▎ — or Qt6Qml is quietly not found, Qt6Quick3D then fails with it, and upstream's
  ▎ if(NOT TARGET Qt::Quick3D)
  ▎     message(NOTICE "Skipping the build as the condition \"TARGET Qt::Quick3D\" is not met.")
  ▎     return()
  ▎ endif()
  ▎ turns the cross build into a successful-but-empty package. That's cheap to rule out: in the cross
  ▎ result, check that libQt6Quick3DPhysics.so, the two QML modules and meta.mainProgram = "cooker" are
  ▎ actually there, and grep the configure log for Skipping the build. A green nix-build alone won't tell
  ▎ you.
```

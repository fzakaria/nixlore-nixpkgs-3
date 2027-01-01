From: "leander-hass" <leander-hass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jolt-physics: Use `apple-sdk_15` as build input
Date: Fri, 01 Jan 2027 20:08:09 +0000
Message-ID: <604936.c8289839098@nixpkgs.nixlore.dev>
In-Reply-To: <604936@nixpkgs.nixlore.dev>
References: <604936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604936#issuecomment-8289839098
X-GitHub-Login: leander-hass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tested your PR and it looks good to me. Because I am relatively new I will just provide the command output for the reviewer:
`nix run nixpkgs#nix-info -- -m`
```txt
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/pha443h90acp9ffp9qcgy62rn7irffjr-source`
```

`nix --extra-experimental-features 'nix-command flakes' \
  build 'github:NixOS/nixpkgs?ref=pull/605177/head#jolt-physics' -L`
```txt
jolt-physics> Running phase: unpackPhase
jolt-physics> unpacking source archive /nix/store/ksm4x6a8wdksd8vqsrn0wj2n9h5fziy8-source
jolt-physics> source root is source
jolt-physics> Running phase: patchPhase
jolt-physics> Running phase: updateAutotoolsGnuConfigScriptsPhase
jolt-physics> Running phase: configurePhase
jolt-physics> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/share/doc/JoltPhysics -DCMAKE_INSTALL_INFODIR=/nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/lib -DCMAKE_STRIP=/nix/store/d5z60i2kw1m1ma3ky1n8vd2gvv1bkaxw-clang-wrapper-21.1.8/bin/strip -DCMAKE_RANLIB=/nix/store/d5z60i2kw1m1ma3ky1n8vd2gvv1bkaxw-clang-wrapper-21.1.8/bin/ranlib -DCMAKE_AR=/nix/store/d5z60i2kw1m1ma3ky1n8vd2gvv1bkaxw-clang-wrapper-21.1.8/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0 -DJPH_USE_MTL:BOOL=FALSE -DCMAKE_EXE_LINKER_FLAGS:STRING=-framework\ CoreFoundation
jolt-physics> -- The CXX compiler identification is Clang 21.1.8
jolt-physics> -- Detecting CXX compiler ABI info
jolt-physics> -- Detecting CXX compiler ABI info - done
jolt-physics> -- Check for working CXX compiler: /nix/store/d5z60i2kw1m1ma3ky1n8vd2gvv1bkaxw-clang-wrapper-21.1.8/bin/clang++ - skipped
jolt-physics> -- Detecting CXX compile features
jolt-physics> -- Detecting CXX compile features - done
jolt-physics> Warning: Interprocedural optimizations are not supported for this target, turn off the option INTERPROCEDURAL_OPTIMIZATION to disable this warning
jolt-physics> -- Could NOT find Vulkan (missing: Vulkan_LIBRARY Vulkan_INCLUDE_DIR) (found version "")
jolt-physics> Cannot build Samples because Vulkan/DirectX/Metal SDK is not available!
jolt-physics> Cannot build JoltViewer because Vulkan/DirectX/Metal SDK is not available!
jolt-physics> -- Configuring done (6.4s)
jolt-physics> -- Generating done (0.1s)
jolt-physics> CMake Warning (unused-cli):
jolt-physics>   Manually-specified variables were not used by the project:
jolt-physics> 
jolt-physics>     BUILD_TESTING
jolt-physics>     CMAKE_C_COMPILER
jolt-physics>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
jolt-physics> 
jolt-physics> 
jolt-physics> -- Build files have been written to: /nix/var/nix/builds/nix-38463-3552292810/source/builddir
jolt-physics> cmake: enabled parallel building
jolt-physics> cmake: enabled parallel installing
jolt-physics> Running phase: buildPhase
jolt-physics> build flags: -j10 SHELL=/nix/store/qw8q0vrdpqj277k12qpv3miiwlz938an-bash-5.3p20/bin/bash
jolt-physics> [  1%] Building CXX object CMakeFiles/Jolt.dir/cmake_pch.hxx.pch
jolt-physics> [  1%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/AABBTree/AABBTreeBuilder.cpp.o
jolt-physics> [  1%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/JobSystemThreadPool.cpp.o
jolt-physics> [  1%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/Memory.cpp.o
jolt-physics> [  1%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/IssueReporting.cpp.o
jolt-physics> [  2%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/JobSystemSingleThreaded.cpp.o
jolt-physics> [  4%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Compute/ComputeSystem.cpp.o
jolt-physics> [  4%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/Factory.cpp.o
jolt-physics> [  5%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/Color.cpp.o
jolt-physics> [  5%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/LinearCurve.cpp.o
jolt-physics> [  5%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/JobSystemWithBarrier.cpp.o
jolt-physics> [  6%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/Profiler.cpp.o
jolt-physics> [  6%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/RTTI.cpp.o
jolt-physics> [  7%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/Semaphore.cpp.o
jolt-physics> [  7%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/StringTools.cpp.o
jolt-physics> [  8%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Core/TickCounter.cpp.o
jolt-physics> [  8%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Geometry/ConvexHullBuilder.cpp.o
jolt-physics> [  9%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Geometry/ConvexHullBuilder2D.cpp.o
jolt-physics> [  9%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Geometry/Indexify.cpp.o
jolt-physics> [  9%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Geometry/OrientedBox.cpp.o
jolt-physics> [ 10%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Math/Vec3.cpp.o
jolt-physics> [ 10%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/ObjectStream/SerializableObject.cpp.o
jolt-physics> [ 11%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Body/Body.cpp.o
jolt-physics> [ 11%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Body/BodyCreationSettings.cpp.o
jolt-physics> [ 12%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Body/BodyInterface.cpp.o
jolt-physics> [ 12%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Body/BodyManager.cpp.o
jolt-physics> [ 12%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Body/MotionProperties.cpp.o
jolt-physics> [ 13%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Character/CharacterBase.cpp.o
jolt-physics> [ 13%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Character/Character.cpp.o
jolt-physics> [ 14%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Body/MassProperties.cpp.o
jolt-physics> [ 14%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Character/CharacterVirtual.cpp.o
jolt-physics> [ 15%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/BroadPhase/BroadPhase.cpp.o
jolt-physics> [ 15%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/BroadPhase/BroadPhaseBruteForce.cpp.o
jolt-physics> [ 16%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/BroadPhase/BroadPhaseQuadTree.cpp.o
jolt-physics> [ 16%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/BroadPhase/QuadTree.cpp.o
jolt-physics> [ 17%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/CastConvexVsTriangles.cpp.o
jolt-physics> [ 17%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/CastSphereVsTriangles.cpp.o
jolt-physics> [ 18%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/CollideConvexVsTriangles.cpp.o
jolt-physics> [ 18%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/CollideSphereVsTriangles.cpp.o
jolt-physics> [ 18%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/CollisionDispatch.cpp.o
jolt-physics> [ 19%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/CollisionGroup.cpp.o
jolt-physics> [ 19%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/EstimateCollisionResponse.cpp.o
jolt-physics> [ 20%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/GroupFilter.cpp.o
jolt-physics> [ 20%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/GroupFilterTable.cpp.o
jolt-physics> [ 21%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/ManifoldBetweenTwoFaces.cpp.o
jolt-physics> [ 21%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/NarrowPhaseQuery.cpp.o
jolt-physics> [ 22%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/NarrowPhaseStats.cpp.o
jolt-physics> [ 22%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/PhysicsMaterial.cpp.o
jolt-physics> [ 22%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/PhysicsMaterialSimple.cpp.o
jolt-physics> [ 23%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/BoxShape.cpp.o
jolt-physics> [ 23%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/CapsuleShape.cpp.o
jolt-physics> [ 24%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/CompoundShape.cpp.o
jolt-physics> [ 24%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/ConvexHullShape.cpp.o
jolt-physics> [ 25%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/ConvexShape.cpp.o
jolt-physics> [ 25%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/CylinderShape.cpp.o
jolt-physics> [ 26%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/DecoratedShape.cpp.o
jolt-physics> [ 26%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/EmptyShape.cpp.o
jolt-physics> [ 27%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/HeightFieldShape.cpp.o
jolt-physics> [ 27%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/MeshShape.cpp.o
jolt-physics> [ 27%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/MutableCompoundShape.cpp.o
jolt-physics> [ 28%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/OffsetCenterOfMassShape.cpp.o
jolt-physics> [ 28%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/PlaneShape.cpp.o
jolt-physics> [ 29%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/RotatedTranslatedShape.cpp.o
jolt-physics> [ 29%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/ScaledShape.cpp.o
jolt-physics> [ 30%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/Shape.cpp.o
jolt-physics> [ 30%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/SphereShape.cpp.o
jolt-physics> [ 31%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/StaticCompoundShape.cpp.o
jolt-physics> [ 31%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/TaperedCapsuleShape.cpp.o
jolt-physics> [ 31%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/TaperedCylinderShape.cpp.o
jolt-physics> [ 32%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/Shape/TriangleShape.cpp.o
jolt-physics> [ 32%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Collision/TransformedShape.cpp.o
jolt-physics> [ 33%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/ConeConstraint.cpp.o
jolt-physics> [ 33%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/Constraint.cpp.o
jolt-physics> [ 34%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/ConstraintManager.cpp.o
jolt-physics> [ 34%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/ContactConstraintManager.cpp.o
jolt-physics> [ 35%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/DistanceConstraint.cpp.o
jolt-physics> [ 35%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/FixedConstraint.cpp.o
jolt-physics> [ 36%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/GearConstraint.cpp.o
jolt-physics> [ 36%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/HingeConstraint.cpp.o
jolt-physics> [ 36%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/MotorSettings.cpp.o
jolt-physics> [ 37%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/PathConstraint.cpp.o
jolt-physics> [ 37%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/PathConstraintPath.cpp.o
jolt-physics> [ 38%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/PathConstraintPathHermite.cpp.o
jolt-physics> [ 38%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/PointConstraint.cpp.o
jolt-physics> [ 39%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/PulleyConstraint.cpp.o
jolt-physics> [ 39%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/RackAndPinionConstraint.cpp.o
jolt-physics> [ 40%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/SixDOFConstraint.cpp.o
jolt-physics> [ 40%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/SliderConstraint.cpp.o
jolt-physics> [ 40%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/SpringSettings.cpp.o
jolt-physics> [ 41%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/SwingTwistConstraint.cpp.o
jolt-physics> [ 41%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Constraints/TwoBodyConstraint.cpp.o
jolt-physics> [ 42%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/DeterminismLog.cpp.o
jolt-physics> [ 42%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Hair/Hair.cpp.o
jolt-physics> [ 43%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Hair/HairSettings.cpp.o
jolt-physics> [ 43%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Hair/HairShaders.cpp.o
jolt-physics> [ 44%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Hair/RegisterHair.cpp.o
jolt-physics> [ 44%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/IslandBuilder.cpp.o
jolt-physics> [ 45%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/LargeIslandSplitter.cpp.o
jolt-physics> [ 45%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/PhysicsScene.cpp.o
jolt-physics> [ 45%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/PhysicsSystem.cpp.o
jolt-physics> [ 46%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/PhysicsUpdateContext.cpp.o
jolt-physics> [ 46%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Ragdoll/Ragdoll.cpp.o
jolt-physics> [ 47%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/SoftBody/SoftBodyCreationSettings.cpp.o
jolt-physics> [ 47%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/SoftBody/SoftBodyMotionProperties.cpp.o
jolt-physics> [ 48%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/SoftBody/SoftBodyShape.cpp.o
jolt-physics> [ 48%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/SoftBody/SoftBodySharedSettings.cpp.o
jolt-physics> [ 49%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/StateRecorderImpl.cpp.o
jolt-physics> [ 49%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Vehicle/MotorcycleController.cpp.o
jolt-physics> [ 50%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Vehicle/TrackedVehicleController.cpp.o
jolt-physics> [ 50%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Vehicle/VehicleAntiRollBar.cpp.o
jolt-physics> [ 50%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Vehicle/VehicleCollisionTester.cpp.o
jolt-physics> [ 51%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Vehicle/VehicleConstraint.cpp.o
jolt-physics> [ 51%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Vehicle/VehicleController.cpp.o
jolt-physics> [ 52%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Vehicle/VehicleDifferential.cpp.o
jolt-physics> [ 52%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Vehicle/VehicleEngine.cpp.o
jolt-physics> [ 53%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Vehicle/VehicleTrack.cpp.o
jolt-physics> [ 53%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Vehicle/VehicleTransmission.cpp.o
jolt-physics> [ 54%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Vehicle/Wheel.cpp.o
jolt-physics> [ 54%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Physics/Vehicle/WheeledVehicleController.cpp.o
jolt-physics> [ 54%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/RegisterTypes.cpp.o
jolt-physics> [ 55%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Renderer/DebugRenderer.cpp.o
jolt-physics> [ 55%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Renderer/DebugRendererPlayback.cpp.o
jolt-physics> [ 56%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Renderer/DebugRendererRecorder.cpp.o
jolt-physics> [ 56%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Renderer/DebugRendererSimple.cpp.o
jolt-physics> [ 57%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Skeleton/SkeletalAnimation.cpp.o
jolt-physics> [ 57%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Skeleton/Skeleton.cpp.o
jolt-physics> [ 57%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Skeleton/SkeletonPose.cpp.o
jolt-physics> [ 58%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Skeleton/SkeletonMapper.cpp.o
jolt-physics> [ 59%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/TriangleSplitter/TriangleSplitter.cpp.o
jolt-physics> [ 59%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/TriangleSplitter/TriangleSplitterBinning.cpp.o
jolt-physics> [ 59%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/TriangleSplitter/TriangleSplitterMean.cpp.o
jolt-physics> [ 60%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/ObjectStream/ObjectStream.cpp.o
jolt-physics> [ 60%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/ObjectStream/ObjectStreamBinaryIn.cpp.o
jolt-physics> [ 61%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/ObjectStream/ObjectStreamBinaryOut.cpp.o
jolt-physics> [ 61%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/ObjectStream/ObjectStreamIn.cpp.o
jolt-physics> [ 62%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/ObjectStream/ObjectStreamOut.cpp.o
jolt-physics> [ 62%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/ObjectStream/ObjectStreamTextIn.cpp.o
jolt-physics> [ 63%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/ObjectStream/ObjectStreamTextOut.cpp.o
jolt-physics> [ 63%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/ObjectStream/TypeDeclarations.cpp.o
jolt-physics> [ 63%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Compute/CPU/ComputeQueueCPU.cpp.o
jolt-physics> [ 64%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Compute/CPU/ComputeBufferCPU.cpp.o
jolt-physics> [ 64%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Compute/CPU/ComputeSystemCPU.cpp.o
jolt-physics> [ 65%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Shaders/HairWrapper.cpp.o
jolt-physics> [ 65%] Building CXX object CMakeFiles/Jolt.dir/nix/var/nix/builds/nix-38463-3552292810/source/Jolt/Shaders/TestComputeWrapper.cpp.o
jolt-physics> [ 66%] Linking CXX static library libJolt.a
jolt-physics> [ 66%] Built target Jolt
jolt-physics> [ 66%] Building CXX object CMakeFiles/HelloWorld.dir/nix/var/nix/builds/nix-38463-3552292810/source/HelloWorld/HelloWorld.cpp.o
jolt-physics> [ 66%] Building CXX object CMakeFiles/PerformanceTest.dir/nix/var/nix/builds/nix-38463-3552292810/source/PerformanceTest/PerformanceTest.cpp.o
jolt-physics> Copying OS X content UnitTests.app/Contents/Resources/icon.icns
jolt-physics> [ 66%] Building CXX object CMakeFiles/UnitTests.dir/cmake_pch.hxx.pch
jolt-physics> [ 67%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/JobSystemTest.cpp.o
jolt-physics> [ 67%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/InsertionSortTest.cpp.o
jolt-physics> [ 67%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/ArrayTest.cpp.o
jolt-physics> [ 67%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/BinaryHeapTest.cpp.o
jolt-physics> [ 69%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Compute/ComputeTests.cpp.o
jolt-physics> [ 69%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/FPFlushDenormalsTest.cpp.o
jolt-physics> [ 69%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/HashCombineTest.cpp.o
jolt-physics> [ 70%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/LinearCurveTest.cpp.o
jolt-physics> [ 70%] Linking CXX executable HelloWorld
jolt-physics> [ 70%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/ScopeExitTest.cpp.o
jolt-physics> [ 70%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/StringToolsTest.cpp.o
jolt-physics> [ 71%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/STLLocalAllocatorTest.cpp.o
jolt-physics> [ 71%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/QuickSortTest.cpp.o
jolt-physics> [ 72%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/UnorderedSetTest.cpp.o
jolt-physics> [ 72%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Core/UnorderedMapTest.cpp.o
jolt-physics> [ 72%] Built target HelloWorld
jolt-physics> [ 73%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Geometry/ClosestPointTests.cpp.o
jolt-physics> [ 73%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Geometry/ConvexHullBuilderTest.cpp.o
jolt-physics> [ 74%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Geometry/EllipseTest.cpp.o
jolt-physics> [ 74%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Geometry/EPATests.cpp.o
jolt-physics> [ 75%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Geometry/GJKTests.cpp.o
jolt-physics> [ 75%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Geometry/PlaneTests.cpp.o
jolt-physics> [ 76%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Geometry/RayAABoxTests.cpp.o
jolt-physics> [ 76%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/BVec16Tests.cpp.o
jolt-physics> [ 76%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/DMat44Tests.cpp.o
jolt-physics> [ 77%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/DVec3Tests.cpp.o
jolt-physics> [ 77%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/EigenValueSymmetricTests.cpp.o
jolt-physics> [ 78%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/HalfFloatTests.cpp.o
jolt-physics> [ 78%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/Mat44Tests.cpp.o
jolt-physics> [ 79%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/MathTests.cpp.o
jolt-physics> [ 79%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/MatrixTests.cpp.o
jolt-physics> [ 80%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/QuatTests.cpp.o
jolt-physics> [ 80%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/UVec4Tests.cpp.o
jolt-physics> [ 81%] Linking CXX executable PerformanceTest
jolt-physics> [ 81%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/TrigonometryTests.cpp.o
jolt-physics> [ 82%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/Vec3Tests.cpp.o
jolt-physics> [ 83%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/VectorTests.cpp.o
jolt-physics> [ 83%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Math/Vec4Tests.cpp.o
jolt-physics> [ 83%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/ActiveEdgesTests.cpp.o
jolt-physics> [ 84%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/BroadPhaseTests.cpp.o
jolt-physics> [ 84%] Built target PerformanceTest
jolt-physics> [ 84%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/CastShapeTests.cpp.o
jolt-physics> [ 85%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/CharacterVirtualTests.cpp.o
jolt-physics> [ 85%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/CollideShapeTests.cpp.o
jolt-physics> [ 86%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/CollidePointTests.cpp.o
jolt-physics> [ 86%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/CollisionGroupTests.cpp.o
jolt-physics> [ 87%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/ContactListenerTests.cpp.o
jolt-physics> [ 87%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/ConvexVsTrianglesTest.cpp.o
jolt-physics> [ 87%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/DistanceConstraintTests.cpp.o
jolt-physics> [ 88%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/EstimateCollisionResponseTest.cpp.o
jolt-physics> [ 88%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/HeightFieldShapeTests.cpp.o
jolt-physics> [ 89%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/HingeConstraintTests.cpp.o
jolt-physics> [ 89%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/MotionQualityLinearCastTests.cpp.o
jolt-physics> [ 90%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/MutableCompoundShapeTests.cpp.o
jolt-physics> [ 90%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/ObjectLayerPairFilterTableTests.cpp.o
jolt-physics> [ 90%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/ObjectLayerPairFilterMaskTests.cpp.o
jolt-physics> [ 91%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/OffsetCenterOfMassShapeTests.cpp.o
jolt-physics> [ 91%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/PathConstraintTests.cpp.o
jolt-physics> [ 92%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/PhysicsDeterminismTests.cpp.o
jolt-physics> [ 92%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/PhysicsStepListenerTests.cpp.o
jolt-physics> [ 93%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/PhysicsTests.cpp.o
jolt-physics> [ 93%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/RayShapeTests.cpp.o
jolt-physics> [ 94%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/SensorTests.cpp.o
jolt-physics> [ 94%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/ShapeFilterTests.cpp.o
jolt-physics> [ 95%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/ShapeTests.cpp.o
jolt-physics> [ 95%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/SixDOFConstraintTests.cpp.o
jolt-physics> [ 95%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/SliderConstraintTests.cpp.o
jolt-physics> [ 96%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/SoftBodyTests.cpp.o
jolt-physics> [ 96%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/SubShapeIDTest.cpp.o
jolt-physics> [ 97%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/TaperedCylinderShapeTests.cpp.o
jolt-physics> [ 97%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/TransformedShapeTests.cpp.o
jolt-physics> [ 98%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/Physics/WheeledVehicleTests.cpp.o
jolt-physics> [ 98%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/PhysicsTestContext.cpp.o
jolt-physics> [ 99%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/UnitTestFramework.cpp.o
jolt-physics> [ 99%] Building CXX object CMakeFiles/UnitTests.dir/nix/var/nix/builds/nix-38463-3552292810/source/UnitTests/ObjectStream/ObjectStreamTest.cpp.o
jolt-physics> [100%] Linking CXX executable UnitTests.app/Contents/MacOS/UnitTests
jolt-physics> [100%] Built target UnitTests
jolt-physics> Running phase: installPhase
jolt-physics> install flags: -j10 SHELL=/nix/store/qw8q0vrdpqj277k12qpv3miiwlz938an-bash-5.3p20/bin/bash install
jolt-physics> [ 66%] Built target Jolt
jolt-physics> [ 66%] Built target HelloWorld
jolt-physics> [ 67%] Built target PerformanceTest
jolt-physics> [100%] Built target UnitTests
jolt-physics> Install the project...
jolt-physics> -- Install configuration: "Release"
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/lib/libJolt.a
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/AABBTree/AABBTreeBuilder.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/AABBTree/AABBTreeToBuffer.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/AABBTree/NodeCodec/NodeCodecQuadTreeHalfFloat.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/AABBTree/TriangleCodec/TriangleCodecIndexed8BitPackSOA4Flags.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ConfigurationString.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/ComputeBuffer.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/ComputeQueue.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/ComputeSystem.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/ComputeShader.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/ARMNeon.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/RISCVVector.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Array.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Atomics.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/BinaryHeap.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/ByteBuffer.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Color.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Core.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Factory.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/FixedSizeFreeList.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/FixedSizeFreeList.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/FPControlWord.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/FPException.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/FPFlushDenormals.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/HashCombine.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/HashTable.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/IncludeWindows.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/InsertionSort.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/IssueReporting.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/JobSystem.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/JobSystem.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/JobSystemSingleThreaded.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/JobSystemThreadPool.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/JobSystemWithBarrier.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/LinearCurve.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/LockFreeHashMap.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/LockFreeHashMap.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/LSANSuppressions.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Memory.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Mutex.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/MutexArray.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/NonCopyable.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/ObjectToIDMap.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Prefetch.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Profiler.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Profiler.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/QuickSort.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Reference.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Result.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/RTTI.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/ScopeExit.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/Semaphore.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/StaticArray.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/STLAlignedAllocator.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/STLAllocator.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/STLLocalAllocator.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/STLTempAllocator.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/StreamIn.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/StreamOut.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/StreamUtils.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/StreamWrapper.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/StridedPtr.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/StringTools.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/TempAllocator.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/TickCounter.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/UnorderedMap.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/UnorderedMapFwd.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/UnorderedSet.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Core/UnorderedSetFwd.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/AABox.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/AABox4.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/ClipPoly.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/ClosestPoint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/ConvexHullBuilder.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/ConvexHullBuilder2D.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/ConvexSupport.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/Ellipse.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/EPAConvexHullBuilder.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/EPAPenetrationDepth.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/GJKClosestPoint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/IndexedTriangle.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/Indexify.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/MortonCode.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/OrientedBox.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/Plane.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/RayAABox.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/RayCapsule.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/RayCylinder.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/RaySphere.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/RayTriangle.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/Sphere.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Geometry/Triangle.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Jolt.cmake
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Jolt.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/BVec16.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/BVec16.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/DMat44.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/DMat44.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Double3.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/DVec3.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/DVec3.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/DynMatrix.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/EigenValueSymmetric.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/FindRoot.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Float2.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Float3.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Float4.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/GaussianElimination.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/HalfFloat.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Mat44.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Mat44.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Math.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/MathTypes.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Matrix.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Quat.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Quat.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Real.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Swizzle.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Trigonometry.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/UVec4.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/UVec4.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Vec3.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Vec3.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Vec4.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Vec4.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Math/Vector.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/ObjectStream.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/SerializableAttribute.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/SerializableAttributeEnum.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/SerializableAttributeTyped.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/SerializableObject.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/TypeDeclarations.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/AllowedDOFs.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/Body.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/Body.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/BodyAccess.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/BodyActivationListener.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/BodyCreationSettings.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/BodyFilter.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/BodyID.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/BodyInterface.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/BodyLock.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/BodyLockInterface.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/BodyLockMulti.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/BodyManager.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/BodyPair.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/BodyType.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/MassProperties.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/MotionProperties.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/MotionProperties.inl
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/MotionQuality.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Body/MotionType.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Character/Character.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Character/CharacterBase.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Character/CharacterID.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Character/CharacterVirtual.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/AABoxCast.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/ActiveEdgeMode.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/ActiveEdges.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/BackFaceMode.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/BroadPhase/BroadPhase.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/BroadPhase/BroadPhaseBruteForce.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/BroadPhase/BroadPhaseLayer.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/BroadPhase/BroadPhaseLayerInterfaceMask.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/BroadPhase/BroadPhaseLayerInterfaceTable.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/BroadPhase/BroadPhaseQuadTree.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/BroadPhase/BroadPhaseQuery.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/BroadPhase/ObjectVsBroadPhaseLayerFilterMask.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/BroadPhase/ObjectVsBroadPhaseLayerFilterTable.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/BroadPhase/QuadTree.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CastConvexVsTriangles.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CastResult.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CastSphereVsTriangles.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CollectFacesMode.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CollideConvexVsTriangles.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CollidePointResult.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CollideShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CollideShapeVsShapePerLeaf.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CollideSoftBodyVertexIterator.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CollideSoftBodyVerticesVsTriangles.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CollideSphereVsTriangles.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CollisionCollector.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CollisionCollectorImpl.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CollisionDispatch.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/CollisionGroup.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/ContactListener.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/EstimateCollisionResponse.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/GroupFilter.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/GroupFilterTable.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/InternalEdgeRemovingCollector.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/ManifoldBetweenTwoFaces.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/NarrowPhaseQuery.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/NarrowPhaseStats.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/ObjectLayer.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/ObjectLayerPairFilterMask.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/ObjectLayerPairFilterTable.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/PhysicsMaterial.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/PhysicsMaterialSimple.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/RayCast.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/BoxShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/CapsuleShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/CompoundShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/CompoundShapeVisitors.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/ConvexHullShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/ConvexShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/CylinderShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/DecoratedShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/EmptyShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/GetTrianglesContext.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/HeightFieldShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/MeshShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/MutableCompoundShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/OffsetCenterOfMassShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/PlaneShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/PolyhedronSubmergedVolumeCalculator.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/RotatedTranslatedShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/ScaledShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/ScaleHelpers.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/Shape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/SphereShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/StaticCompoundShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/SubShapeID.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/SubShapeIDPair.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/TaperedCapsuleShape.gliffy
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/TaperedCapsuleShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/TaperedCylinderShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/Shape/TriangleShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/ShapeCast.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/ShapeFilter.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/SimShapeFilter.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/SimShapeFilterWrapper.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/SortReverseAndStore.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Collision/TransformedShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/CalculateSolverSteps.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConeConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/Constraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintManager.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/AngleConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/AngularFrictionConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/AxisConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/ContactConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/DualAxisConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/GearConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/HingeRotationConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/IndependentAxisConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/PointConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/RackAndPinionConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/RotationEulerConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/RotationQuatConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/SpringPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ConstraintPart/SwingTwistConstraintPart.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/ContactConstraintManager.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/DistanceConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/FixedConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/GearConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/HingeConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/MotorSettings.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/PathConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/PathConstraintPath.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/PathConstraintPathHermite.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/PointConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/PulleyConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/RackAndPinionConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/SixDOFConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/SliderConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/SpringSettings.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/SwingTwistConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Constraints/TwoBodyConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/DeterminismLog.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/EActivation.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/EPhysicsUpdateError.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Hair/Hair.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Hair/HairSettings.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Hair/HairShaders.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Hair/RegisterHair.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/IslandBuilder.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/LargeIslandSplitter.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/PhysicsLock.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/PhysicsScene.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/PhysicsSettings.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/PhysicsStepListener.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/PhysicsSystem.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/PhysicsUpdateContext.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Ragdoll/Ragdoll.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/SoftBody/SoftBodyContactListener.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/SoftBody/SoftBodyCreationSettings.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/SoftBody/SoftBodyManifold.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/SoftBody/SoftBodyMotionProperties.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/SoftBody/SoftBodyShape.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/SoftBody/SoftBodySharedSettings.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/SoftBody/SoftBodyUpdateContext.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/SoftBody/SoftBodyVertex.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/StateRecorder.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/StateRecorderImpl.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Vehicle/MotorcycleController.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Vehicle/TrackedVehicleController.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Vehicle/VehicleAntiRollBar.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Vehicle/VehicleCollisionTester.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Vehicle/VehicleConstraint.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Vehicle/VehicleController.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Vehicle/VehicleDifferential.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Vehicle/VehicleEngine.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Vehicle/VehicleTrack.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Vehicle/VehicleTransmission.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Vehicle/Wheel.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Physics/Vehicle/WheeledVehicleController.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/RegisterTypes.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Renderer/DebugRenderer.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Renderer/DebugRendererPlayback.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Renderer/DebugRendererRecorder.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Renderer/DebugRendererSimple.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Skeleton/SkeletalAnimation.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Skeleton/Skeleton.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Skeleton/SkeletonMapper.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Skeleton/SkeletonPose.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/TriangleSplitter/TriangleSplitter.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/TriangleSplitter/TriangleSplitterBinning.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/TriangleSplitter/TriangleSplitterMean.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/GetPrimitiveTypeOfType.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/ObjectStreamBinaryIn.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/ObjectStreamBinaryOut.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/ObjectStreamIn.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/ObjectStreamOut.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/ObjectStreamTextIn.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/ObjectStreamTextOut.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/ObjectStream/ObjectStreamTypes.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/CPU/ComputeQueueCPU.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/CPU/ComputeBufferCPU.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/CPU/ComputeSystemCPU.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/CPU/ComputeShaderCPU.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/CPU/HLSLToCPP.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/CPU/ShaderWrapper.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/CPU/WrapShaderBegin.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/CPU/WrapShaderBindings.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Compute/CPU/WrapShaderEnd.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/include/Jolt/Shaders/HairWrapper.h
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/lib/cmake/Jolt/JoltConfig.cmake
jolt-physics> -- Installing: /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/lib/cmake/Jolt/JoltConfig-release.cmake
jolt-physics> Running phase: fixupPhase
jolt-physics> checking for references to /nix/var/nix/builds/nix-38463-3552292810/ in /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0...
jolt-physics> patching script interpreter paths in /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0
jolt-physics> stripping (with command strip and flags -S) in /nix/store/vwki7g7q8w8gz0cck27y4p5xbvzld1n5-jolt-physics-5.6.0/lib
```

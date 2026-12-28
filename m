From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qmplay2: 26.06.27 -> 26.12.21
Date: Mon, 28 Dec 2026 15:30:18 +0000
Message-ID: <548515.c8155240252@nixpkgs.nixlore.dev>
In-Reply-To: <548515@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515#issuecomment-8155240252
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for the groundwork! I polished it up a bit on top of your draft — could you take a look and review it?
> 
> I build current pr as qt6/qt5 `nix run github:NixOS/nixpkgs/pull/548515/head#qmplay2-qt{5,6}`, both working good
> 
> I check final package.nix of this pr; `nano "${$(nix eval --raw "github:NixOS/nixpkgs/pull/548515/head#qmplay2-qt6.meta.position")%%:*}"`
> 
>     1. qmplay2 is still wrapped with deno; this was a temporary solution I [proposed](https://github.com/NixOS/nixpkgs/issues/522179#issue-4484656807) to fix the yt-dlp built into qmplay2, but now we have a better solution, we've replaced the yt-dlp built into qmplay2 with the nix version of yt-dlp, it's already have deno as [default js runtime](https://github.com/NixOS/nixpkgs/blob/08188e72276848880a783b2a36619fe3766f3173/pkgs/by-name/yt/yt-dlp/package.nix#L9) so now we don't need deno at qmplay2.
> 
>     2. unnecessary dependencies: libxcb(part of libx11); expat(not used in current CMake); libglvnd(qmplay2 use `Qt6::OpenGL` not direct OpenGL like `find_package(OpenGL)` so it's dependency of [qt5.qtbase](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/modules/qtbase.nix#L156)  [qt6.qtbase](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-6/modules/qtbase/default.nix#L112))
> 
>     3. qt6.qttools/qt5.qttools must be nativeBuildInput, not buildInput
> 
> 
> rubberband is buildInput for both versions qt5/6 not only for 6, it's pitching tool for changing video speed
> 
> libx11 is loaded dynamically, not standard linking so it needs
> 
> ```
> qtWrapperArgs = [
>   "--prefix" "LD_LIBRARY_PATH" ":" "${lib.makeLibraryPath [ libx11 ]}"
> ];
> ```
> 
> qt5 build needs also qt5.qtsvg
> 
> 
> ```
>       --replace-fail 'tr("\"youtube-dl\" has been successfully updated!")' \
>                       'tr("\"yt-dlp\" is managed by your package manager, please update your system")' \
>     substituteInPlace src/gui/MainWidget.cpp \
>       --replace-fail \
>         'if (settings.getBool("AutoUpdates"))' \
>         'if (false) // nix disabled, updates are managed by nixpkgs'
> ```
> 
> i found upstream CMake have USE_UPDATES so change it on (lib.cmakeBool "USE_UPDATES" false)
> 
> 
> ```
> if(USE_VULKAN)
>     set(Vulkan_INCLUDE_DIRS
>         "${CMAKE_SOURCE_DIR}/src/qmplay2/vulkan/headers/include")
>     add_subdirectory(src/qmvk)
> endif()
> ```
> 
> qmplay must have src/qmplay2/vulkan/headers/include
> 
> `chmod --recursive 744 qmvk` i don't think cmake need qmvk as executables at build
> 
> my final version of qmplay2, qt5/qt6 builds and working
> 
> [package.txt](https://github.com/user-attachments/files/36899196/package.txt)

thanks @blurrq for testing qt5/6 and all the cleanups! applied your fixes to the pr and added you to Co-authored-by.

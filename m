From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.1.0 -> 2.2.0
Date: Sat, 11 Mar 2017 16:10:10 +0000
Message-ID: <22710.c285877708@nixpkgs.nixlore.dev>
In-Reply-To: <22710@nixpkgs.nixlore.dev>
References: <22710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22710#issuecomment-285877708
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 This is the error message when I use qt5 wrappers:

> OPTIONS='--pure --show-trace' sh ~/scripts/nix-scripts/run-nix-shell.sh openshot-qt
> + source /home/atorres/scripts/nix-scripts/common-vars.sh
> ++ NIXPKGS=/Attic/Programming/github/nixpkgs
> ++ LOCALINST=/home/atorres/fakeroot/nixpkgs
> ++ OPTIONS='--pure --show-trace'
> ++ OUTPUTS=/home/atorres/fakeroot/nixpkgs/outputs
> ++ DERIVATIONS=/home/atorres/fakeroot/nixpkgs/derivations
> + BUILDME=openshot-qt
> + DEFAULTS=' --pure --option build-use-sandbox true'
> + nix-build --run-env --pure --option build-use-sandbox true --pure --show-trace /Attic/Programming/github/nixpkgs -A openshot-qt --out-link /home/atorres/fakeroot/nixpkgs/outputs/openshot-qt --drv-link /home/atorres/fakeroot/nixpkgs/derivations/openshot-qt
> these derivations will be built:
>   /nix/store/lpqk5l7j7881zly6m6p528m30nbsrh3c-libopenshot-0.1.3.drv
> building path(s) ‘/nix/store/0ssng3xlfrsqgdif5ap1v8rm99f83lgq-libopenshot-0.1.3’
> unpacking sources
> unpacking source archive /nix/store/3ildzb3jci78xp9z4m5r1cp21x34d1p9-libopenshot-v0.1.3-src
> source root is libopenshot-v0.1.3-src
> patching sources
> configuring
> fixing cmake files...
> cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/0ssng3xlfrsqgdif5ap1v8rm99f83lgq-libopenshot-0.1.3/include -DCMAKE_INSTALL_LIBDIR=/nix/store/0ssng3xlfrsqgdif5ap1v8rm99f83lgq-libopenshot-0.1.3/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/0ssng3xlfrsqgdif5ap1v8rm99f83lgq-libopenshot-0.1.3/lib -DCMAKE_INSTALL_PREFIX=/nix/store/0ssng3xlfrsqgdif5ap1v8rm99f83lgq-libopenshot-0.1.3
> --------------------------------------------------------------
> Welcome to the OpenShot Build System! CMake will now check for all required build
> dependencies and notify you of any missing files or other issues. If you have any
> questions or issues, please visit <http://www.openshot.org/>.
> --------------------------------------------------------------
> Determining Version Number (from Version.h file)
> --> MAJOR Version: 0
> --> MINOR Version: 1
> --> BUILD Version: 3
> --> SO/API/ABI Version: 0
> --> VERSION: 0.1.3
>
> CMake Warning (dev) at CMakeLists.txt:66 (PROJECT):
>   Policy CMP0048 is not set: project() command manages VERSION variables.
>   Run "cmake --help-policy CMP0048" for policy details.  Use the cmake_policy
>   command to set the policy and suppress this warning.
>
>   The following variable(s) would be set to empty:
>
>     PROJECT_VERSION
> This warning is for project developers.  Use -Wno-dev to suppress it.
>
> -- The C compiler identification is GNU 5.4.0
> -- The CXX compiler identification is GNU 5.4.0
> -- Check for working C compiler: /nix/store/wgvrkijby0awhqkyfkj0qp9cc4921hd9-gcc-wrapper-5.4.0/bin/gcc
> -- Check for working C compiler: /nix/store/wgvrkijby0awhqkyfkj0qp9cc4921hd9-gcc-wrapper-5.4.0/bin/gcc -- works
> -- Detecting C compiler ABI info
> -- Detecting C compiler ABI info - done
> -- Detecting C compile features
> -- Detecting C compile features - done
> -- Check for working CXX compiler: /nix/store/wgvrkijby0awhqkyfkj0qp9cc4921hd9-gcc-wrapper-5.4.0/bin/g++
> -- Check for working CXX compiler: /nix/store/wgvrkijby0awhqkyfkj0qp9cc4921hd9-gcc-wrapper-5.4.0/bin/g++ -- works
> -- Detecting CXX compiler ABI info
> -- Detecting CXX compiler ABI info - done
> -- Detecting CXX compile features
> -- Detecting CXX compile features - done
> --------------------------------------------------------------
> Generating build files for openshot (0.1.3)
> -- Found ImageMagick: /nix/store/4hcja2f3dszjjdwxqyvjrk4cr3xcmv3m-imagemagick-6.9.7-6/lib/libMagick++-6.Q16.so (found version "6.9.7-6")
> -- Found FFMPEG: /nix/store/xyqg2hync0mgkbr730v3y9z4279qx6v5-ffmpeg-3.1.7/lib/libavformat.so;/nix/store/xyqg2hync0mgkbr730v3y9z4279qx6v5-ffmpeg-3.1.7/lib/libavcodec.so;/nix/store/xyqg2hync0mgkbr730v3y9z4279qx6v5-ffmpeg-3.1.7/lib/libavutil.so;/nix/store/xyqg2hync0mgkbr730v3y9z4279qx6v5-ffmpeg-3.1.7/lib/libavdevice.so;/nix/store/xyqg2hync0mgkbr730v3y9z4279qx6v5-ffmpeg-3.1.7/lib/libswscale.so;/nix/store/xyqg2hync0mgkbr730v3y9z4279qx6v5-ffmpeg-3.1.7/lib/libavresample.so
> /nix/store/lfk2dz1l91b7fdznlnw6id1d2pcvfxm9-libopenshot-audio-0.1.2
> -- Found LIBOPENSHOT_AUDIO: /nix/store/lfk2dz1l91b7fdznlnw6id1d2pcvfxm9-libopenshot-audio-0.1.2/lib/libopenshot-audio.so
> 'LIBOPENSHOT_AUDIO_INCLUDE_DIRS:/nix/store/lfk2dz1l91b7fdznlnw6id1d2pcvfxm9-libopenshot-audio-0.1.2/include/libopenshot-audio'
> CMake Error at src/CMakeLists.txt:98 (find_package):
>   By not providing "FindQt5Widgets.cmake" in CMAKE_MODULE_PATH this project
>   has asked CMake to find a package configuration file provided by
>   "Qt5Widgets", but CMake did not find one.
>
>   Could not find a package configuration file provided by "Qt5Widgets" with
>   any of the following names:
>
>     Qt5WidgetsConfig.cmake
>     qt5widgets-config.cmake
>
>   Add the installation prefix of "Qt5Widgets" to CMAKE_PREFIX_PATH or set
>   "Qt5Widgets_DIR" to a directory containing one of the above files.  If
>   "Qt5Widgets" provides a separate development package or SDK, be sure it has
>   been installed.
>
>
> -- Configuring incomplete, errors occurred!
> See also "/tmp/nix-build-libopenshot-0.1.3.drv-0/libopenshot-v0.1.3-src/build/CMakeFiles/CMakeOutput.log".
> builder for ‘/nix/store/lpqk5l7j7881zly6m6p528m30nbsrh3c-libopenshot-0.1.3.drv’ failed with exit code 1
> error: build of ‘/nix/store/lpqk5l7j7881zly6m6p528m30nbsrh3c-libopenshot-0.1.3.drv’ failed
> /nix/var/nix/profiles/per-user/atorres/fullEnv/bin/nix-build: failed to build all dependencies
>

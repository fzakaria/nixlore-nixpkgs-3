From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anbox installation fails
Date: Sat, 18 May 2019 09:32:31 +0000
Message-ID: <61666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61666
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try installing `anbox` I am met with an error.

### Steps to reproduce

```
$uilding CXX object external/xdg/CMakeFiles/xdg_test.dir/xdg_test.cpp.o
Scanning dependencies of target list_cpu_features
[ 33%] Building C object external/cpu_features/CMakeFiles/list_cpu_features.dir/src/utils/list_cpu_features.c.o
/build/source/external/cpu_features/src/utils/list_cpu_features.c: In function 'PrintEscapedAscii':
/build/source/external/cpu_features/src/utils/list_cpu_features.c:29:5: warning: switch missing default case [-Wswitch-default]
     switch (*str) {
     ^~~~~~
[ 33%] Linking C executable list_cpu_features
[ 33%] Built target list_cpu_features
[ 34%] Linking CXX static library libGLESv1_dec.a
[ 34%] Built target GLESv1_dec
[ 35%] Linking CXX static library libGLESv2_dec.a
[ 35%] Built target GLESv2_dec
Scanning dependencies of target OpenGLESDispatch
[ 36%] Building CXX object external/android-emugl/host/libs/libOpenGLESDispatch/CMakeFiles/OpenGLESDispatch.dir/EGLDispatch.cpp.o
[ 36%] Building CXX object external/android-emugl/host/libs/libOpenGLESDispatch/CMakeFiles/OpenGLESDispatch.dir/GLESv2Dispatch.cpp.o
[ 36%] Building CXX object external/android-emugl/host/libs/libOpenGLESDispatch/CMakeFiles/OpenGLESDispatch.dir/GLESv1Dispatch.cpp.o
[ 37%] Linking CXX executable xdg_test
[ 37%] Linking CXX static library libOpenGLESDispatch.a
[ 37%] Built target OpenGLESDispatch
[ 37%] Built target xdg_test
Scanning dependencies of target anbox-core
[ 37%] Building CXX object src/CMakeFiles/anbox-core.dir/anbox/android/intent.cpp.o
[ 37%] Building CXX object src/CMakeFiles/anbox-core.dir/anbox/android/ip_config_builder.cpp.o
[ 38%] Building CXX object src/CMakeFiles/anbox-core.dir/anbox/application/database.cpp.o
[ 38%] Building CXX object src/CMakeFiles/anbox-core.dir/anbox/application/launcher_storage.cpp.o
[ 39%] Building CXX object src/CMakeFiles/anbox-core.dir/anbox/audio/server.cpp.o
[ 39%] Building CXX object src/CMakeFiles/anbox-core.dir/anbox/bridge/android_api_stub.cpp.o
[ 39%] Building CXX object src/CMakeFiles/anbox-core.dir/anbox/bridge/platform_api_skeleton.cpp.o
/build/source/src/anbox/bridge/android_api_stub.cpp: In member function 'virtual void anbox::bridge::AndroidApiStub::launch(const anbox::android::Intent&, const anbox::graphics::Rect&, const anbox::wm::Stack::Id&)':
/build/source/src/anbox/bridge/android_api_stub.cpp:107:25: error: 'NewCallback' is not a member of 'google::protobuf'
       google::protobuf::NewCallback(this, &AndroidApiStub::application_launched,
                         ^~~~~~~~~~~
/build/source/src/anbox/bridge/android_api_stub.cpp: In member function 'void anbox::bridge::AndroidApiStub::set_focused_task(const int32_t&)':
/build/source/src/anbox/bridge/android_api_stub.cpp:141:43: error: 'NewCallback' is not a member of 'google::protobuf'
                         google::protobuf::NewCallback(
                                           ^~~~~~~~~~~
/build/source/src/anbox/bridge/android_api_stub.cpp: In member function 'void anbox::bridge::AndroidApiStub::remove_task(const int32_t&)':
/build/source/src/anbox/bridge/android_api_stub.cpp:170:43: error: 'NewCallback' is not a member of 'google::protobuf'
                         google::protobuf::NewCallback(
                                           ^~~~~~~~~~~
/build/source/src/anbox/bridge/android_api_stub.cpp: In member function 'void anbox::bridge::AndroidApiStub::resize_task(const int32_t&, const anbox::graphics::Rect&, const int32_t&)':
/build/source/src/anbox/bridge/android_api_stub.cpp:208:43: error: 'NewCallback' is not a member of 'google::protobuf'
                         google::protobuf::NewCallback(
                                           ^~~~~~~~~~~
make[2]: *** [src/CMakeFiles/anbox-core.dir/build.make:128: src/CMakeFiles/anbox-core.dir/anbox/bridge/android_api_stub.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/src/anbox/bridge/platform_api_skeleton.cpp: In member function 'void anbox::bridge::PlatformApiSkeleton::set_clipboard_data(const anbox::protobuf::bridge::ClipboardData*, anbox::protobuf::rpc::Void*, google::protobuf::Closure*)':
/build/source/src/anbox/bridge/platform_api_skeleton.cpp:54:7: error: invalid use of incomplete type 'class google::protobuf::Closure'
   done->Run();
       ^~
In file included from /build/source/src/anbox/bridge/platform_api_skeleton.cpp:18:0:
/build/source/src/anbox/bridge/platform_api_skeleton.h:26:7: note: forward declaration of 'class google::protobuf::Closure'
 class Closure;
       ^~~~~~~
/build/source/src/anbox/bridge/platform_api_skeleton.cpp: In member function 'void anbox::bridge::PlatformApiSkeleton::get_clipboard_data(const anbox::protobuf::rpc::Void*, anbox::protobuf::bridge::ClipboardData*, google::protobuf::Closure*)':
/build/source/src/anbox/bridge/platform_api_skeleton.cpp:66:7: error: invalid use of incomplete type 'class google::protobuf::Closure'
   done->Run();
       ^~
In file included from /build/source/src/anbox/bridge/platform_api_skeleton.cpp:18:0:
/build/source/src/anbox/bridge/platform_api_skeleton.h:26:7: note: forward declaration of 'class google::protobuf::Closure'
 class Closure;
       ^~~~~~~
make[2]: *** [src/CMakeFiles/anbox-core.dir/build.make:141: src/CMakeFiles/anbox-core.dir/anbox/bridge/platform_api_skeleton.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1074: src/CMakeFiles/anbox-core.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/4nari1x9lw64gxw6gc4h5g3y8f1kzm3g-anbox-unstable-2019-03-07.drv' failed with exit code 2
error: build of '/nix/store/4nari1x9lw64gxw6gc4h5g3y8f1kzm3g-anbox-unstable-2019-03-07.drv' failed
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.0, NixOS, 19.09pre173166.373488e6f4c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(tycho): `"nixos-unstable-small-19.09pre172431.b854767dac6"`
 - channels(root): `"nixos-19.09pre176329.d2602779281"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

@ maintainers: @edwtjo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61666

From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unityhub: init at 2.2.2
Date: Mon, 02 Dec 2019 09:18:50 +0000
Message-ID: <65391.c560306384@nixpkgs.nixlore.dev>
In-Reply-To: <65391@nixpkgs.nixlore.dev>
References: <65391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65391#issuecomment-560306384
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


unity3d =  buildFHSUserEnv rec {
                  name = "unity3d";
                  targetPkgs = pkgs: with pkgs; [  appstream-glib gtk2 gdk_pixbuf glib libGL libGLU nss nspr alsaLib  cups libcap fontconfig freetype pango cairo dbus expat zlib libpng12 udev tbb libpqxx gtk3 coreutils git python37Full nix-index gsettings-desktop-schemas breeze-gtk breeze-icons gnome3.adwaita-icon-theme fontconfig.lib xlibs.libXext.out xlibs.libXfixes.out fontconfig_210.lib xlibs.libX11.out xlibs.libXi.out libcap_progs.lib xlibs.libXcomposite.out atk.out xlibs.libSM.out cups.lib gnome2.gtk.out glib.out alsaLib.out xlibs.libXcursor.out xlibs.libXrender.out freetype.out libglvnd.out libGLU_combined.out zlib.out gnome2.GConf.out xlibs.libXtst.out cairo.out gcc-unwrapped.lib libGLU.out xlibs.libxcb.out xlibs.libXdamage.out dbus_libs.lib gnome2.pango.out nspr.out nssTools.out xorg_sys_opengl.out expat.out gdk_pixbuf.out xlibs.libICE.out gtk3.out xlibs.libXrandr.out  ];
                  profile = ''
                    export XDG_DATA_DIRS="${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/gsettings-desktop-schemas-3.32.0/:${pkgs.gtk3}/share/gsettings-schemas/gtk+3-3.24.10"
                  '';
                  runScript = let
                    UNITY_EDITORS="~/Unity/Editor";
                  in pkgs.writeScript "unity3d" ''
                    GTK_THEME=Adwaita:dark exec ${UNITY_EDITORS}/Unity
                  '';
                };

------------------
Thanks @leo60228

but webgl files.. problem

EM="$EDITOR/Data/PlaybackEngines/WebGLSupport/BuildTools/Emscripten"
FAST="$EDITOR/Data/PlaybackEngines/WebGLSupport/BuildTools/Emscripten_FastComp_Linux"
<--- (clang++ or python)  libtinfo.so.5 ERROR

------------------
**ERROR 1:**

Failed running python "~/Unity/Editor/Data/PlaybackEngines/WebGLSupport/BuildTools/Emscripten/emcc" @"~/Downloads/u_car/ff/Assets/../Temp/emcc_arguments.resp"

stdout:
stderr:~/Unity/Editor/Data/PlaybackEngines/WebGLSupport/BuildTools/Emscripten_FastComp_Linux/opt: error while loading shared libraries: libtinfo.so.5: cannot open shared object file: No such file or directoryERROR:root:Failed to run llvm optimizations:
UnityEngine.GUIUtility:ProcessEvent(Int32, IntPtr)

------------------
**ERROR 2:**

Exception: Failed building WebGL Player.
UnityEditor.WebGL.ProgramUtils.StartProgramChecked (System.Diagnostics.ProcessStartInfo p) (at /Users/builduser/buildslave/unity/build/PlatformDependent/WebGL/Extensions/Unity.WebGL.extensions/ProgramUtils.cs:48)
UnityEditor.WebGL.WebGlBuildPostprocessor.EmscriptenLink (UnityEditor.Modules.BuildPostProcessArgs args, System.Boolean wasmBuild, System.String sourceFiles, System.String sourceFilesHash) (at /Users/builduser/buildslave/unity/build/PlatformDependent/WebGL/Extensions/Unity.WebGL.extensions/BuildPostprocessor.cs:432)
UnityEditor.WebGL.WebGlBuildPostprocessor.LinkBuild (UnityEditor.Modules.BuildPostProcessArgs args) (at /Users/builduser/buildslave/unity/build/PlatformDependent/WebGL/Extensions/Unity.WebGL.extensions/BuildPostprocessor.cs:482)
UnityEditor.WebGL.WebGlBuildPostprocessor.PostProcess (UnityEditor.Modules.BuildPostProcessArgs args) (at /Users/builduser/buildslave/unity/build/PlatformDependent/WebGL/Extensions/Unity.WebGL.extensions/BuildPostprocessor.cs:954)
UnityEditor.Modules.DefaultBuildPostprocessor.PostProcess (UnityEditor.Modules.BuildPostProcessArgs args, UnityEditor.BuildProperties& outProperties) (at /home/builduser/buildslave/unity/build/Editor/Mono/Modules/DefaultBuildPostprocessor.cs:27)
UnityEditor.PostprocessBuildPlayer.Postprocess (UnityEditor.BuildTargetGroup targetGroup, UnityEditor.BuildTarget target, System.String installPath, System.String companyName, System.String productName, System.Int32 width, System.Int32 height, UnityEditor.BuildOptions options, UnityEditor.RuntimeClassRegistry usedClassRegistry, UnityEditor.Build.Reporting.BuildReport report) (at /home/builduser/buildslave/unity/build/Editor/Mono/BuildPipeline/PostprocessBuildPlayer.cs:286)
UnityEngine.GUIUtility:ProcessEvent(Int32, IntPtr)
------------------------------------------

Some of my currently unity-hub (appimage-run) doesn't work at all on my NixonOS.
So I think we need to solve the problem in the HOME folder by decompressing it and copying
Modify the installation default.nix script on the /nix/store, try... try...But failed.
I've lost all day.
I gave it up.

Now it's just,   @leo60228 his  way. Thanks help me~* ~,.~

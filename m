From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity3d, chrome-sandbox permissions
Date: Mon, 10 Apr 2017 00:06:03 +0000
Message-ID: <22513.c292823263@nixpkgs.nixlore.dev>
In-Reply-To: <22513@nixpkgs.nixlore.dev>
References: <22513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22513#issuecomment-292823263
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Here are my logs:
```
mono profile = '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0'
Initialize mono
Mono path[0] = '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed'
Mono path[1] = '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0'
Mono path[2] = '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityScript'
Mono path[3] = '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0'
Mono config path = '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/etc'
Using monoOptions --debugger-agent=transport=dt_socket,embedding=1,defer=y,address=0.0.0.0:56201
Desktop is 2560 x 1080 @ 60 Hz

Selecting FBConfig
GLX_FBCONFIG_ID=141
GLX_BUFFER_SIZE=32
GLX_DOUBLEBUFFER=1
GLX_RED_SIZE=8
GLX_GREEN_SIZE=8
GLX_BLUE_SIZE=8
GLX_ALPHA_SIZE=8
GLX_DEPTH_SIZE=24
GLX_STENCIL_SIZE=8
GLX_SAMPLES_ARB=0
GLX_SAMPLE_BUFFERS_ARB=0
GLX_STEREO=0
GLX_CONFIG_CAVEAT=NONE


LICENSE SYSTEM [201749 17:1:36] No start/stop license dates set

LICENSE SYSTEM [201749 17:1:36] Next license update check is after 2017-04-07T18:33:55

ATTENTION: default value of option force_s3tc_enable overridden by environment.
[0409/170137:ERROR:sandbox_linux.cc(308)] InitializeSandbox() called with multiple threads in process gpu-process
[0409/170137:ERROR:gpu_process_transport_factory.cc(402)] Failed to establish GPU channel.
IsTimeToCheckForNewEditor: Update time 0 current 1491782508
Receiving unhandled NULL exception
Launching bug reporter
#0  0x007ffc15156740 in funlockfile
#1  0x007ffc15156cf8 in pthread_join
#2  0x007ffc15156d00 in util_queue_killall_and_wait
#3  0x007ffc15156d30 in atexit_handler
#4  0x007ffc15156d50 in __run_exit_handlers
#5  0x007ffc15156d80 in exit
#6  0x007ffc15156d90 in AmIBeingDebugged()
#7  0x007ffc15156dc0 in Application::InitializeProject()
#8  0x007ffc151573f0 in InitializeUnity(void*)
#9  0x007ffc15157470 in g_timeout_dispatch
#10 0x007ffc15157490 in g_main_context_dispatch
#11 0x007ffc15157520 in g_main_context_iterate.isra.29
#12 0x007ffc15157580 in g_main_loop_run
#13 0x007ffc151575b0 in gtk_main
#14 0x007ffc15157630 in main
#15 0x007ffc151579b0 in __libc_start_main
#16 0x007ffc15157a70 in _start
Lying about chrome-sandbox access rights...
/home/dd/unity/test_project_1
This application failed to start because it could not find or load the Qt platform plugin "xcb".

Available platform plugins are: xcb.

Reinstalling the application may fix this problem.
UpdateMenuTitleForLanguage: 10


Importing game controller configs
Parsing config 03000000ba2200002010000001010000,Jess Technology USB Game Controller,a:b2,b:b1,back:b8,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:,leftshoulder:b4,lefttrigger:b6,leftx:a0,lefty:a1,rightshoulder:b5,righttrigger:b7,rightx:a3,righty:a2,start:b9,x:b3,y:b0,
Searching for joysticks with GUID 03000000ba2200002010000001010000
Parsing config 030000006d04000018c2000010010000,Logitech RumblePad 2,a:b1,b:b2,y:b3,x:b0,start:b9,back:b8,leftstick:b10,rightstick:b11,leftshoulder:b4,rightshoulder:b5,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b6,righttrigger:b7,030000006d04000019c2000010010000,Logitech Cordless RumblePad 2,a:b1,b:b2,back:b8,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:,leftshoulder:b4,leftstick:b10,lefttrigger:b6,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b11,righttrigger:b7,rightx:a2,righty:a3,start:b9,x:b0,y:b3,
Searching for joysticks with GUID 030000006d04000018c2000010010000
Parsing config 030000006d0400001dc2000014400000,Logitech F310 Gamepad,a:b0,b:b1,back:b6,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000006d0400001dc2000014400000
Parsing config 030000006d0400001ec2000020200000,Logitech F510 Gamepad,a:b0,b:b1,back:b6,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000006d0400001ec2000020200000
Parsing config 030000006d04000019c2000011010000,Logitech F710 Gamepad (DInput),a:b1,b:b2,back:b8,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,leftshoulder:b4,leftstick:b10,lefttrigger:b6,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b11,righttrigger:b7,rightx:a2,righty:a3,start:b9,x:b0,y:b3,
Searching for joysticks with GUID 030000006d04000019c2000011010000
Parsing config 030000006d0400001fc2000005030000,Logitech F710 Gamepad (XInput),a:b0,b:b1,back:b6,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000006d0400001fc2000005030000
Parsing config 030000004c0500006802000011010000,PS3 Controller (USB),a:b14,b:b13,back:b0,dpdown:b6,dpleft:b7,dpright:b5,dpup:b4,guide:b16,leftshoulder:b10,leftstick:b1,lefttrigger:b8,leftx:a0,lefty:a1,rightshoulder:b11,rightstick:b2,righttrigger:b9,rightx:a2,righty:a3,start:b3,x:b15,y:b12,
Searching for joysticks with GUID 030000004c0500006802000011010000
Parsing config 030000004c050000c405000011010000,PS4 Controller (USB),a:b1,b:b2,back:b8,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b12,leftshoulder:b4,leftstick:b10,lefttrigger:a3,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b11,righttrigger:a4,rightx:a2,righty:a5,start:b9,x:b0,y:b3,
Searching for joysticks with GUID 030000004c050000c405000011010000
Parsing config 050000004c050000c405000000010000,PS4 Controller (Bluetooth),a:b1,b:b2,back:b8,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b12,leftshoulder:b4,leftstick:b10,lefttrigger:a3,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b11,righttrigger:a4,rightx:a2,righty:a5,start:b9,x:b0,y:b3,
Searching for joysticks with GUID 050000004c050000c405000000010000
Parsing config 03000000de280000ff11000001000000,Valve Streaming Gamepad,a:b0,b:b1,back:b6,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 03000000de280000ff11000001000000
Parsing config 030000005e0400008e02000014010000,X360 Controller (xpad),a:b0,b:b1,back:b6,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000005e0400008e02000014010000
Parsing config 030000005e0400008e02000010010000,X360 Controller,a:b0,b:b1,back:b6,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000005e0400008e02000010010000
Parsing config 030000005e0400001907000000010000,X360 Wireless Controller,a:b0,b:b1,back:b6,dpdown:b14,dpleft:b11,dpright:b12,dpup:b13,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000005e0400001907000000010000
Parsing config 030000005e0400009102000007010000,X360 Wireless Controller,a:b0,b:b1,back:b6,dpdown:b14,dpleft:b11,dpright:b12,dpup:b13,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000005e0400009102000007010000
Parsing config 060000004c0500006802000000010000,PS3 Controller (Bluetooth),a:b14,b:b13,y:b12,x:b15,start:b3,guide:b16,back:b0,leftstick:b1,rightstick:b2,leftshoulder:b10,rightshoulder:b11,dpup:b4,dpleft:b7,dpdown:b6,dpright:b5,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b8,righttrigger:b9,
Searching for joysticks with GUID 060000004c0500006802000000010000
Parsing config 030000008f0e00001200000010010000,GreenAsia Inc. USB Wireless 2.4GHz Gamepad,a:b2,b:b1,y:b0,x:b3,start:b9,guide:,back:b8,leftstick:b10,rightstick:b11,leftshoulder:b6,rightshoulder:b7,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b4,righttrigger:b5,
Searching for joysticks with GUID 030000008f0e00001200000010010000
Parsing config 030000004f04000009d0000000010000,Thrustmaster Run'N' Drive Wireless PS3,a:b1,b:b2,x:b0,y:b3,start:b9,guide:b12,back:b8,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftshoulder:b4,rightshoulder:b5,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b6,righttrigger:b7,
Searching for joysticks with GUID 030000004f04000009d0000000010000
Parsing config 030000004f04000008d0000000010000,Thrustmaster Run'N' Drive Wireless,a:b1,b:b2,x:b0,y:b3,start:b9,back:b8,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftshoulder:b4,rightshoulder:b5,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a5,lefttrigger:b6,righttrigger:b7,
Searching for joysticks with GUID 030000004f04000008d0000000010000
Parsing config 03000000100800000100000010010000,Twin USB PS2 Adapter,a:b2,b:b1,y:b0,x:b3,start:b9,guide:,back:b8,leftstick:b10,rightstick:b11,leftshoulder:b6,rightshoulder:b7,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a3,righty:a2,lefttrigger:b4,righttrigger:b5,
Searching for joysticks with GUID 03000000100800000100000010010000
Parsing config 03000000a306000023f6000011010000,Saitek Cyborg V.1 Game Pad,a:b1,b:b2,y:b3,x:b0,start:b9,guide:b12,back:b8,leftstick:b10,rightstick:b11,leftshoulder:b4,rightshoulder:b5,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a4,lefttrigger:b6,righttrigger:b7,
Searching for joysticks with GUID 03000000a306000023f6000011010000
Parsing config 030000004f04000020b3000010010000,Thrustmaster 2 in 1 DT,a:b0,b:b2,y:b3,x:b1,start:b9,guide:,back:b8,leftstick:b10,rightstick:b11,leftshoulder:b4,rightshoulder:b6,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b5,righttrigger:b7,
Searching for joysticks with GUID 030000004f04000020b3000010010000
Parsing config 030000004f04000023b3000000010000,Thrustmaster Dual Trigger 3-in-1,x:b0,a:b1,b:b2,y:b3,back:b8,start:b9,dpleft:h0.8,dpdown:h0.0,dpdown:h0.4,dpright:h0.0,dpright:h0.2,dpup:h0.0,dpup:h0.1,leftshoulder:h0.0,leftshoulder:b4,lefttrigger:b6,rightshoulder:b5,righttrigger:b7,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a5,
Searching for joysticks with GUID 030000004f04000023b3000000010000
Parsing config 030000008f0e00000300000010010000,GreenAsia Inc. USB Joystick,x:b3,a:b2,b:b1,y:b0,back:b8,start:b9,dpleft:h0.8,dpdown:h0.0,dpdown:h0.4,dpright:h0.0,dpright:h0.2,dpup:h0.0,dpup:h0.1,leftshoulder:h0.0,leftshoulder:b6,lefttrigger:b4,rightshoulder:b7,righttrigger:b5,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a3,righty:a2,
Searching for joysticks with GUID 030000008f0e00000300000010010000
Parsing config 030000006d04000016c2000010010000,Logitech Dual Action,x:b0,a:b1,b:b2,y:b3,back:b8,start:b9,dpleft:h0.8,dpdown:h0.0,dpdown:h0.4,dpright:h0.0,dpright:h0.2,dpup:h0.0,dpup:h0.1,leftshoulder:h0.0,dpup:h0.1,leftshoulder:h0.0,leftshoulder:b4,lefttrigger:b6,rightshoulder:b5,righttrigger:b7,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a3,
Searching for joysticks with GUID 030000006d04000016c2000010010000
Parsing config 03000000260900008888000000010000,GameCube,a:b0,b:b2,y:b3,x:b1,start:b7,leftshoulder:,rightshoulder:b6,dpup:h0.1,dpleft:h0.8,rightstick:,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:a4,righttrigger:a5,
Searching for joysticks with GUID 03000000260900008888000000010000
Parsing config 030000006d04000011c2000010010000,Logitech WingMan Cordless RumblePad,a:b0,b:b1,y:b4,x:b3,start:b8,guide:b5,back:b2,leftshoulder:b6,rightshoulder:b7,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a3,righty:a4,lefttrigger:b9,righttrigger:b10,
Searching for joysticks with GUID 030000006d04000011c2000010010000
Parsing config 05000000d6200000ad0d000001000000,Moga Pro,a:b0,b:b1,y:b3,x:b2,start:b6,leftstick:b7,rightstick:b8,leftshoulder:b4,rightshoulder:b5,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:a5,righttrigger:a4,
Searching for joysticks with GUID 05000000d6200000ad0d000001000000
Parsing config 0300000000f000000300000000010000,RetroUSB.com RetroPad,a:b1,b:b5,x:b0,y:b4,back:b2,start:b3,leftshoulder:b6,rightshoulder:b7,leftx:a0,lefty:a1,
Searching for joysticks with GUID 0300000000f000000300000000010000
Parsing config 030000006f0e00001f01000000010000,Generic X-Box pad,x:b2,a:b0,b:b1,y:b3,back:b6,guide:b8,start:b7,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,dpup:h0.1,leftshoulder:b4,lefttrigger:a2,rightshoulder:b5,righttrigger:a5,leftstick:b9,rightstick:b10,leftx:a0,lefty:a1,rightx:a3,righty:a4,
Searching for joysticks with GUID 030000006f0e00001f01000000010000
Parsing config 03000000280400000140000000010000,Gravis GamePad Pro USB,x:b0,a:b1,b:b2,y:b3,back:b8,start:b9,leftshoulder:b4,lefttrigger:b6,rightshoulder:b5,righttrigger:b7,leftx:a0,lefty:a1,
Searching for joysticks with GUID 03000000280400000140000000010000
Parsing config 030000005e0400008902000021010000,Microsoft X-Box pad v2 (US),platform:Linux,x:b3,a:b0,b:b1,y:b4,back:b6,start:b7,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,dpup:h0.1,leftshoulder:b5,lefttrigger:a2,rightshoulder:b2,righttrigger:a5,leftstick:b8,rightstick:b9,leftx:a0,lefty:a1,rightx:a3,righty:a4,
Searching for joysticks with GUID 030000005e0400008902000021010000
Parsing config 030000006f0e00001e01000011010000,Rock Candy Gamepad for PS3,platform:Linux,a:b1,b:b2,x:b0,y:b3,back:b8,start:b9,guide:b12,leftshoulder:b4,rightshoulder:b5,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b6,righttrigger:b7,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,
Searching for joysticks with GUID 030000006f0e00001e01000011010000
Parsing config 030000008916000000fd000024010000,Razer Onza Tournament,a:b0,b:b1,y:b3,x:b2,start:b7,guide:b8,back:b6,leftstick:b9,rightstick:b10,leftshoulder:b4,rightshoulder:b5,dpup:b13,dpleft:b11,dpdown:b14,dpright:b12,leftx:a0,lefty:a1,rightx:a3,righty:a4,lefttrigger:a2,righttrigger:a5,
Searching for joysticks with GUID 030000008916000000fd000024010000
Parsing config 030000004f04000000b3000010010000,Thrustmaster Firestorm Dual Power,a:b0,b:b2,y:b3,x:b1,start:b10,guide:b8,back:b9,leftstick:b11,rightstick:b12,leftshoulder:b4,rightshoulder:b6,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b5,righttrigger:b7,
Searching for joysticks with GUID 030000004f04000000b3000010010000
Parsing config 03000000250900000500000000010000,Sony PS2 pad with SmartJoy adapter,a:b2,b:b1,y:b0,x:b3,start:b8,back:b9,leftstick:b10,rightstick:b11,leftshoulder:b6,rightshoulder:b7,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b4,righttrigger:b5,
Searching for joysticks with GUID 03000000250900000500000000010000
Parsing config 03000000790000000600000010010000,DragonRise Inc. Generic USB Joystick,x:b3,a:b2,b:b1,y:b0,back:b8,start:b9,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,dpup:h0.1,leftshoulder:b4,lefttrigger:b6,rightshoulder:b5,righttrigger:b7,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a3,righty:a4,
Searching for joysticks with GUID 03000000790000000600000010010000
Parsing config 03000000666600000488000000010000,Super Joy Box 5 Pro,a:b2,b:b1,x:b3,y:b0,back:b9,start:b8,leftshoulder:b6,rightshoulder:b7,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b4,righttrigger:b5,dpup:b12,dpleft:b15,dpdown:b14,dpright:b13,
Searching for joysticks with GUID 03000000666600000488000000010000
Parsing config 05000000362800000100000002010000,OUYA Game Controller,a:b0,b:b3,dpdown:b9,dpleft:b10,dpright:b11,dpup:b8,guide:b14,leftshoulder:b4,leftstick:b6,lefttrigger:a2,leftx:a0,lefty:a1,platform:Linux,rightshoulder:b5,rightstick:b7,righttrigger:a5,rightx:a3,righty:a4,x:b1,y:b2,
Searching for joysticks with GUID 05000000362800000100000002010000
Parsing config 05000000362800000100000003010000,OUYA Game Controller,a:b0,b:b3,dpdown:b9,dpleft:b10,dpright:b11,dpup:b8,guide:b14,leftshoulder:b4,leftstick:b6,lefttrigger:a2,leftx:a0,lefty:a1,platform:Linux,rightshoulder:b5,rightstick:b7,righttrigger:a5,rightx:a3,righty:a4,x:b1,y:b2,
Searching for joysticks with GUID 05000000362800000100000003010000
Parsing config 030000008916000001fd000024010000,Razer Onza Classic Edition,platform:Linux,x:b2,a:b0,b:b1,y:b3,back:b6,guide:b8,start:b7,dpleft:b11,dpdown:b14,dpright:b12,dpup:b13,leftshoulder:b4,lefttrigger:a2,rightshoulder:b5,righttrigger:a5,leftstick:b9,rightstick:b10,leftx:a0,lefty:a1,rightx:a3,righty:a4,
Searching for joysticks with GUID 030000008916000001fd000024010000
Parsing config 030000005e040000d102000001010000,Microsoft X-Box One pad,platform:Linux,x:b2,a:b0,b:b1,y:b3,back:b6,guide:b8,start:b7,dpleft:h0.8,dpdown:h0.0,dpdown:h0.4,dpright:h0.0,dpright:h0.2,dpup:h0.0,dpup:h0.1,leftshoulder:h0.0,leftshoulder:b4,lefttrigger:a2,rightshoulder:b5,righttrigger:a5,leftstick:b9,rightstick:b10,leftx:a0,lefty:a1,rightx:a3,righty:a4,
Searching for joysticks with GUID 030000005e040000d102000001010000
Parsing config 03000000790000001100000010010000,RetroLink Saturn Classic Controller,platform:Linux,x:b3,a:b0,b:b1,y:b4,back:b5,guide:b2,start:b8,leftshoulder:b6,rightshoulder:b7,leftx:a0,lefty:a1,
Searching for joysticks with GUID 03000000790000001100000010010000
Parsing config 050000007e0500003003000001000000,Nintendo Wii U Pro Controller,platform:Linux,a:b0,b:b1,x:b3,y:b2,back:b8,start:b9,guide:b10,leftshoulder:b4,rightshoulder:b5,leftstick:b11,rightstick:b12,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b6,righttrigger:b7,dpup:b13,dpleft:b15,dpdown:b14,dpright:b16,
Searching for joysticks with GUID 050000007e0500003003000001000000
Parsing config 030000005e0400008e02000004010000,Microsoft X-Box 360 pad,platform:Linux,a:b0,b:b1,x:b2,y:b3,back:b6,start:b7,guide:b8,leftshoulder:b4,rightshoulder:b5,leftstick:b9,rightstick:b10,leftx:a0,lefty:a1,rightx:a3,righty:a4,lefttrigger:a2,righttrigger:a5,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,
Searching for joysticks with GUID 030000005e0400008e02000004010000
Loading GUID <-> Path mappings...0.000898 seconds
Loading Asset Database...0.003317 seconds
Audio: FMOD Profiler initialized on port 54900
AudioManager: Using ALSA: default
AssetDatabase consistency checks...6.165964 seconds
Initialize engine version: 5.3.5f1 (0054d4ddb170)
Forcing GfxDevice: OpenGL
GPU_MEMORY_INFO_DEDICATED_VIDMEM_NVX: 4160212
OpenGL:
    Version:  OpenGL 3.0 [3.0 Mesa 17.0.2]
    Renderer: Gallium 0.4 on AMD POLARIS10 (DRM 3.9.0 / 4.10.9, LLVM 3.9.1)
    Vendor:   X.Org
    VRAM:     4063 MB
    Extensions: GL_ARB_multisample GL_EXT_abgr GL_EXT_bgra GL_EXT_blend_color GL_EXT_blend_minmax GL_EXT_blend_subtract GL_EXT_copy_texture GL_EXT_polygon_offset GL_EXT_subtexture GL_EXT_texture_object GL_EXT_vertex_array GL_EXT_compiled_vertex_array GL_EXT_texture GL_EXT_texture3D GL_IBM_rasterpos_clip GL_ARB_point_parameters GL_EXT_draw_range_elements GL_EXT_packed_pixels GL_EXT_point_parameters GL_EXT_rescale_normal GL_EXT_separate_specular_color GL_EXT_texture_edge_clamp GL_SGIS_generate_mipmap GL_SGIS_texture_border_clamp GL_SGIS_texture_edge_clamp GL_SGIS_texture_lod GL_ARB_framebuffer_sRGB GL_ARB_multitexture GL_EXT_framebuffer_sRGB GL_IBM_multimode_draw_arrays GL_IBM_texture_mirrored_repeat GL_ARB_texture_cube_map GL_ARB_texture_env_add GL_ARB_transpose_matrix GL_EXT_blend_func_separate GL_EXT_fog_coord GL_EXT_multi_draw_arrays GL_EXT_secondary_color GL_EXT_texture_env_add GL_EXT_texture_filter_anisotropic GL_EXT_texture_lod_bias GL_INGR_blend_func_separate GL_NV_blend_square GL_NV_light_max_exponent GL_NV_texgen_reflection GL_NV_texture_env_combine4 GL_S3_s3tc GL_SUN_multi_draw_arrays GL_ARB_texture_border_clamp GL_ARB_texture_compression GL_EXT_framebuffer_object GL_EXT_texture_compression_s3tc GL_EXT_texture_env_combine GL_EXT_texture_env_dot3 GL_MESA_window_pos GL_NV_packed_depth_stencil GL_NV_texture_rectangle GL_ARB_depth_texture GL_ARB_occlusion_query GL_ARB_shadow GL_ARB_texture_env_combine GL_ARB_texture_env_crossbar GL_ARB_texture_env_dot3 GL_ARB_texture_mirrored_repeat GL_ARB_window_pos GL_ATI_fragment_shader GL_EXT_stencil_two_side GL_EXT_texture_cube_map GL_NV_depth_clamp GL_NV_fog_distance GL_APPLE_packed_pixels GL_APPLE_vertex_array_object GL_ARB_draw_buffers GL_ARB_fragment_program GL_ARB_fragment_shader GL_ARB_shader_objects GL_ARB_vertex_program GL_ARB_vertex_shader GL_ATI_draw_buffers GL_ATI_texture_env_combine3 GL_ATI_texture_float GL_EXT_depth_bounds_test GL_EXT_shadow_funcs GL_EXT_stencil_wrap GL_MESA_pack_invert GL_NV_primitive_restart GL_ARB_depth_clamp GL_ARB_fragment_program_shadow GL_ARB_half_float_pixel GL_ARB_occlusion_query2 GL_ARB_point_sprite GL_ARB_shading_language_100 GL_ARB_sync GL_ARB_texture_non_power_of_two GL_ARB_vertex_buffer_object GL_ATI_blend_equation_separate GL_EXT_blend_equation_separate GL_OES_read_format GL_ARB_color_buffer_float GL_ARB_pixel_buffer_object GL_ARB_texture_compression_rgtc GL_ARB_texture_float GL_ARB_texture_rectangle GL_ATI_texture_compression_3dc GL_EXT_packed_float GL_EXT_pixel_buffer_object GL_EXT_texture_compression_dxt1 GL_EXT_texture_compression_rgtc GL_EXT_texture_mirror_clamp GL_EXT_texture_rectangle GL_EXT_texture_sRGB GL_EXT_texture_shared_exponent GL_ARB_framebuffer_object GL_EXT_framebuffer_blit GL_EXT_framebuffer_multisample GL_EXT_packed_depth_stencil GL_ARB_vertex_array_object GL_ATI_separate_stencil GL_ATI_texture_mirror_once GL_EXT_draw_buffers2 GL_EXT_draw_instanced GL_EXT_gpu_program_parameters GL_EXT_texture_array GL_EXT_texture_compression_latc GL_EXT_texture_integer GL_EXT_texture_sRGB_decode GL_EXT_timer_query GL_OES_EGL_image GL_AMD_performance_monitor GL_ARB_copy_buffer GL_ARB_depth_buffer_float GL_ARB_draw_instanced GL_ARB_half_float_vertex GL_ARB_instanced_arrays GL_ARB_map_buffer_range GL_ARB_texture_rg GL_ARB_texture_swizzle GL_ARB_vertex_array_bgra GL_EXT_texture_swizzle GL_EXT_vertex_array_bgra GL_NV_conditional_render GL_AMD_conservative_depth GL_AMD_draw_buffers_blend GL_AMD_seamless_cubemap_per_texture GL_AMD_shader_stencil_export GL_ARB_ES2_compatibility GL_ARB_blend_func_extended GL_ARB_debug_output GL_ARB_draw_buffers_blend GL_ARB_draw_elements_base_vertex GL_ARB_explicit_attrib_location GL_ARB_fragment_coord_conventions GL_ARB_provoking_vertex GL_ARB_sample_shading GL_ARB_sampler_objects GL_ARB_seamless_cube_map GL_ARB_shader_stencil_export GL_ARB_shader_texture_lod GL_ARB_texture_cube_map_array GL_ARB_texture_gather GL_ARB_texture_multisample GL_ARB_texture_query_lod GL_ARB_texture_rgb10_a2ui GL_ARB_uniform_buffer_object GL_ARB_vertex_type_2_10_10_10_rev GL_ATI_meminfo GL_EXT_provoking_vertex GL_EXT_texture_snorm GL_MESA_texture_signed_rgba GL_NV_texture_barrier GL_ARB_get_program_binary GL_ARB_robustness GL_ARB_separate_shader_objects GL_ARB_shader_bit_encoding GL_ARB_shader_precision GL_ARB_texture_compression_bptc GL_ARB_timer_query GL_ARB_transform_feedback2 GL_ARB_transform_feedback3 GL_NV_vdpau_interop GL_ANGLE_texture_compression_dxt3 GL_ANGLE_texture_compression_dxt5 GL_ARB_base_instance GL_ARB_compressed_texture_pixel_storage GL_ARB_conservative_depth GL_ARB_internalformat_query GL_ARB_map_buffer_alignment GL_ARB_shader_atomic_counters GL_ARB_shader_image_load_store GL_ARB_shading_language_420pack GL_ARB_shading_language_packing GL_ARB_texture_storage GL_ARB_transform_feedback_instanced GL_EXT_framebuffer_multisample_blit_scaled GL_EXT_transform_feedback GL_AMD_shader_trinary_minmax GL_ARB_ES3_compatibility GL_ARB_arrays_of_arrays GL_ARB_clear_buffer_object GL_ARB_compute_shader GL_ARB_copy_image GL_ARB_explicit_uniform_location GL_ARB_framebuffer_no_attachments GL_ARB_invalidate_subdata GL_ARB_program_interface_query GL_ARB_robust_buffer_access_behavior GL_ARB_shader_image_size GL_ARB_shader_storage_buffer_object GL_ARB_stencil_texturing GL_ARB_texture_query_levels GL_ARB_texture_storage_multisample GL_ARB_texture_view GL_ARB_vertex_attrib_binding GL_KHR_debug GL_KHR_robustness GL_AMD_pinned_memory GL_ARB_buffer_storage GL_ARB_clear_texture GL_ARB_compute_variable_group_size GL_ARB_internalformat_query2 GL_ARB_multi_bind GL_ARB_query_buffer_object GL_ARB_seamless_cubemap_per_texture GL_ARB_shader_draw_parameters GL_ARB_texture_mirror_clamp_to_edge GL_ARB_texture_stencil8 GL_ARB_vertex_type_10f_11f_11f_rev GL_EXT_shader_integer_mix GL_NVX_gpu_memory_info GL_ARB_clip_control GL_ARB_conditional_render_inverted GL_ARB_cull_distance GL_ARB_derivative_control GL_ARB_get_texture_sub_image GL_ARB_pipeline_statistics_query GL_ARB_shader_texture_image_samples GL_ARB_texture_barrier GL_EXT_polygon_offset_clamp GL_KHR_context_flush_control GL_KHR_robust_buffer_access_behavior GL_ARB_shader_atomic_counter_ops GL_MESA_shader_integer_functions 
GLX Extensions: GLX_ARB_create_context GLX_ARB_create_context_profile GLX_ARB_create_context_robustness GLX_ARB_fbconfig_float GLX_ARB_framebuffer_sRGB GLX_ARB_get_proc_address GLX_ARB_multisample GLX_EXT_import_context GLX_EXT_visual_info GLX_EXT_visual_rating GLX_EXT_fbconfig_packed_float GLX_EXT_framebuffer_sRGB GLX_EXT_create_context_es2_profile GLX_EXT_create_context_es_profile GLX_MESA_copy_sub_buffer GLX_MESA_multithread_makecurrent GLX_MESA_query_renderer GLX_MESA_swap_control GLX_OML_swap_method GLX_OML_sync_control GLX_SGI_make_current_read GLX_SGI_swap_control GLX_SGI_video_sync GLX_SGIS_multisample GLX_SGIX_fbconfig GLX_SGIX_pbuffer GLX_SGIX_visual_select_group GLX_EXT_texture_from_pixmap GLX_INTEL_swap_event GLX_EXT_buffer_age 
Setting maxVSyncInterval to 4
GL: Detected 4063 MB VRAM
Begin MonoManager ReloadAssembly
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/UnityEngine.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/UnityEditor.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Unity.Locator.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Unity.DataContract.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/System.Core.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Unity.IvyParser.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/System.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/System.Xml.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/System.Configuration.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PackageManager/Unity/PackageManager/5.3.5/Unity.PackageManager.dll (this message is harmless)
Initializing Unity.PackageManager (PackageManager) v5.3.5 for Unity v5.3.5f1
Setting Android v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/AndroidPlayer
Setting StandaloneLinux v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/LinuxStandaloneSupport
Setting StandaloneOSXIntel v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/MacStandaloneSupport
Setting SamsungTV v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/STVPlayer
Setting Tizen v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/TizenPlayer
Setting WebGL v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WebGLSupport
Setting StandaloneWindows v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WindowsStandaloneSupport
Setting Advertisements v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements
  UnityEngine.Advertisements.dll (Extension) GUID: 739bbd9f364b4268874f9fd86ab3beef
  Editor/UnityEditor.Advertisements.dll (Extension) GUID: 97decbdab0634cdd991f8d23ddf0dead
Setting EditorTestsRunner v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner
  Editor/nunit.framework.dll (Extension) GUID: 7cbab2be89b54486bbd23a6fe637d30e
  Editor/UnityEditor.EditorTestsRunner.dll (Extension) GUID: 3c0ad459c1534645b5d603b7cc258f97
Setting GUISystem v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem
  UnityEngine.UI.dll (Extension) GUID: f5f67c52d1564df4a8936ccd202a3bd8
  Editor/UnityEditor.UI.dll (Extension) GUID: 80a3616ca19596e4da0f10f14d241e9f
Setting UNetHLAPI v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking
  UnityEngine.Networking.dll (Extension) GUID: 870353891bb340e2b2a9c8707e7419ba
  Editor/UnityEditor.Networking.dll (Extension) GUID: 5f32cd94baa94578a686d4b9d6b660f7
Setting TreeEditor v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor
  Editor/UnityEditor.TreeEditor.dll (Extension) GUID: adebbd281f1a4ef3a30be7f21937e02f
Setting UnityAnalytics v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/UnityAnalytics
  UnityEngine.Analytics.dll (Extension) GUID: 852E56802EB941638ACBB491814497B0
Setting UnityPurchasing v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/UnityPurchasing
  UnityEngine.Purchasing.dll (Extension) GUID: 8E0CD8ED44D4412CBE0642067ABC9E44
Registering custom dll's ...
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/AndroidPlayer/UnityEditor.Android.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/TizenPlayer/UnityEditor.Tizen.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/STVPlayer/UnityEditor.SamsungTV.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WebGLSupport/UnityEditor.WebGL.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/LinuxStandaloneSupport/UnityEditor.LinuxStandalone.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WindowsStandaloneSupport/UnityEditor.WindowsStandalone.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/MacStandaloneSupport/UnityEditor.OSXStandalone.Extensions.dll
Registered in 40.670540 seconds.
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PackageManager/Unity/PackageManager/5.3.5/Unity.PackageManager.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PackageManager/Unity/PackageManager/5.3.5/Unity.PackageManager.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements/Editor/UnityEditor.Advertisements.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements/Editor/UnityEditor.Advertisements.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/nunit.framework.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/nunit.framework.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/UnityEditor.EditorTestsRunner.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/UnityEditor.EditorTestsRunner.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/UnityEngine.UI.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/UnityEngine.UI.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/Editor/UnityEditor.UI.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/Editor/UnityEditor.UI.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/UnityEngine.Networking.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/UnityEngine.Networking.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/Editor/UnityEditor.Networking.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/Editor/UnityEditor.Networking.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor/Editor/UnityEditor.TreeEditor.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor/Editor/UnityEditor.TreeEditor.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/UnityEditor.Graphs.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/UnityEditor.Graphs.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/AndroidPlayer/UnityEditor.Android.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/AndroidPlayer/UnityEditor.Android.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/TizenPlayer/UnityEditor.Tizen.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/TizenPlayer/UnityEditor.Tizen.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/STVPlayer/UnityEditor.SamsungTV.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/STVPlayer/UnityEditor.SamsungTV.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WebGLSupport/UnityEditor.WebGL.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WebGLSupport/UnityEditor.WebGL.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/LinuxStandaloneSupport/UnityEditor.LinuxStandalone.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/LinuxStandaloneSupport/UnityEditor.LinuxStandalone.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WindowsStandaloneSupport/UnityEditor.WindowsStandalone.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WindowsStandaloneSupport/UnityEditor.WindowsStandalone.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/MacStandaloneSupport/UnityEditor.OSXStandalone.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/MacStandaloneSupport/UnityEditor.OSXStandalone.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/nunit.core.interfaces.dll (this message is harmless)
Refreshing native plugins compatible for Editor in 233.51 ms, found 0 plugins.
Preloading 0 native plugins for Editor in 0.00 ms.
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Mono.Cecil.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/UnityScript.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Unity.SerializationLogic.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/ICSharpCode.NRefactory.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/System.Xml.Linq.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/nunit.core.dll (this message is harmless)
Mono: successfully reloaded assembly
- Completed reload, in 78.502 seconds
Registering platform support modules:
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/Boo.Lang.Compiler.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/Boo.Lang.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/Boo.Lang.Parser.dll (this message is harmless)
Downloading http://update.unity3d.com/5.3/ivy.xml to /tmp/unity/51d3ffb9-b442-4448-b99a-b5b7152d7eea/ivy.xml
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/UnityScript.Lang.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/Mono.Security.dll (this message is harmless)
Registered platform support modules in: 0.1226897s.
Native extension for OSXStandalone target not found
Native extension for WindowsStandalone target not found
Native extension for LinuxStandalone target not found
Native extension for WebGL target not found
Native extension for SamsungTV target not found
Native extension for Tizen target not found
Native extension for Android target not found
Task failed: Verifier Task
Reloading assemblies after script compilation.
Begin MonoManager ReloadAssembly
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/UnityEngine.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/UnityEditor.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Unity.Locator.dll (this message is harmless)
Registering custom dll's ...
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/AndroidPlayer/UnityEditor.Android.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/TizenPlayer/UnityEditor.Tizen.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/STVPlayer/UnityEditor.SamsungTV.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WebGLSupport/UnityEditor.WebGL.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/LinuxStandaloneSupport/UnityEditor.LinuxStandalone.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WindowsStandaloneSupport/UnityEditor.WindowsStandalone.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/MacStandaloneSupport/UnityEditor.OSXStandalone.Extensions.dll
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/System.Core.dll (this message is harmless)
Registered in 1.508206 seconds.
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PackageManager/Unity/PackageManager/5.3.5/Unity.PackageManager.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PackageManager/Unity/PackageManager/5.3.5/Unity.PackageManager.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements/Editor/UnityEditor.Advertisements.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements/Editor/UnityEditor.Advertisements.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/nunit.framework.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/nunit.framework.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/UnityEditor.EditorTestsRunner.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/UnityEditor.EditorTestsRunner.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/UnityEngine.UI.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/UnityEngine.UI.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/Editor/UnityEditor.UI.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/Editor/UnityEditor.UI.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/UnityEngine.Networking.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/UnityEngine.Networking.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/Editor/UnityEditor.Networking.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/Editor/UnityEditor.Networking.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor/Editor/UnityEditor.TreeEditor.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor/Editor/UnityEditor.TreeEditor.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/UnityEditor.Graphs.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/UnityEditor.Graphs.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/AndroidPlayer/UnityEditor.Android.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/AndroidPlayer/UnityEditor.Android.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/TizenPlayer/UnityEditor.Tizen.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/TizenPlayer/UnityEditor.Tizen.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/STVPlayer/UnityEditor.SamsungTV.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/STVPlayer/UnityEditor.SamsungTV.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WebGLSupport/UnityEditor.WebGL.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WebGLSupport/UnityEditor.WebGL.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/LinuxStandaloneSupport/UnityEditor.LinuxStandalone.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/LinuxStandaloneSupport/UnityEditor.LinuxStandalone.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WindowsStandaloneSupport/UnityEditor.WindowsStandalone.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WindowsStandaloneSupport/UnityEditor.WindowsStandalone.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/MacStandaloneSupport/UnityEditor.OSXStandalone.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/MacStandaloneSupport/UnityEditor.OSXStandalone.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/nunit.core.interfaces.dll (this message is harmless)
Refreshing native plugins compatible for Editor in 73.88 ms, found 0 plugins.
Preloading 0 native plugins for Editor in 0.00 ms.
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Unity.DataContract.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Mono.Cecil.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/UnityScript.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Unity.SerializationLogic.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/ICSharpCode.NRefactory.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/System.Xml.Linq.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Unity.IvyParser.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/nunit.core.dll (this message is harmless)
Mono: successfully reloaded assembly
- Completed reload, in  3.125 seconds
Initializing Unity.PackageManager (PackageManager) v5.3.5 for Unity v5.3.5f1
Setting Android v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/AndroidPlayer
Setting StandaloneLinux v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/LinuxStandaloneSupport
Setting StandaloneOSXIntel v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/MacStandaloneSupport
Setting SamsungTV v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/STVPlayer
Setting Tizen v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/TizenPlayer
Setting WebGL v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WebGLSupport
Setting StandaloneWindows v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WindowsStandaloneSupport
Setting Advertisements v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements
  UnityEngine.Advertisements.dll (Extension) GUID: 739bbd9f364b4268874f9fd86ab3beef
  Editor/UnityEditor.Advertisements.dll (Extension) GUID: 97decbdab0634cdd991f8d23ddf0dead
Setting EditorTestsRunner v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner
  Editor/nunit.framework.dll (Extension) GUID: 7cbab2be89b54486bbd23a6fe637d30e
  Editor/UnityEditor.EditorTestsRunner.dll (Extension) GUID: 3c0ad459c1534645b5d603b7cc258f97
Setting GUISystem v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem
  UnityEngine.UI.dll (Extension) GUID: f5f67c52d1564df4a8936ccd202a3bd8
  Editor/UnityEditor.UI.dll (Extension) GUID: 80a3616ca19596e4da0f10f14d241e9f
Setting UNetHLAPI v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking
  UnityEngine.Networking.dll (Extension) GUID: 870353891bb340e2b2a9c8707e7419ba
  Editor/UnityEditor.Networking.dll (Extension) GUID: 5f32cd94baa94578a686d4b9d6b660f7
Setting TreeEditor v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor
  Editor/UnityEditor.TreeEditor.dll (Extension) GUID: adebbd281f1a4ef3a30be7f21937e02f
Setting UnityAnalytics v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/UnityAnalytics
  UnityEngine.Analytics.dll (Extension) GUID: 852E56802EB941638ACBB491814497B0
Setting UnityPurchasing v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/UnityPurchasing
  UnityEngine.Purchasing.dll (Extension) GUID: 8E0CD8ED44D4412CBE0642067ABC9E44
Registering platform support modules:
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/Boo.Lang.Compiler.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/Boo.Lang.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/Boo.Lang.Parser.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/UnityScript.Lang.dll (this message is harmless)
Registered platform support modules in: 0.0491667s.
Native extension for OSXStandalone target not found
Native extension for WindowsStandalone target not found
Native extension for LinuxStandalone target not found
Native extension for WebGL target not found
Native extension for SamsungTV target not found
Native extension for Tizen target not found
Native extension for Android target not found
Validating Project structure ... 0.000251 seconds.
Refresh: detecting if any assets need to be imported or removed ... Refresh: elapses 4.429877 seconds
Updating Library/BuildPlayer.prefs - GUID: 00000000000000005000000000000000...
 done. [Time: 37.564999 ms] 
Updating /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/UnityEditor.EditorTestsRunner.dll - GUID: 3c0ad459c1534645b5d603b7cc258f97...
 done. [Time: 862.640015 ms] 
Updating /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/Editor/UnityEditor.Networking.dll - GUID: 5f32cd94baa94578a686d4b9d6b660f7...
 done. [Time: 813.927002 ms] 
Updating /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements/UnityEngine.Advertisements.dll - GUID: 739bbd9f364b4268874f9fd86ab3beef...
 done. [Time: 813.952026 ms] 
Updating /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/nunit.framework.dll - GUID: 7cbab2be89b54486bbd23a6fe637d30e...
 done. [Time: 847.860962 ms] 
Updating /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/Editor/UnityEditor.UI.dll - GUID: 80a3616ca19596e4da0f10f14d241e9f...
 done. [Time: 873.979980 ms] 
Updating /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/UnityAnalytics/UnityEngine.Analytics.dll - GUID: 852e56802eb941638acbb491814497b0...
 done. [Time: 847.643982 ms] 
Updating /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/UnityEngine.Networking.dll - GUID: 870353891bb340e2b2a9c8707e7419ba...
 done. [Time: 863.617004 ms] 
Updating /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/UnityPurchasing/UnityEngine.Purchasing.dll - GUID: 8e0cd8ed44d4412cbe0642067abc9e44...
 done. [Time: 870.773987 ms] 
Updating /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements/Editor/UnityEditor.Advertisements.dll - GUID: 97decbdab0634cdd991f8d23ddf0dead...
 done. [Time: 902.553040 ms] 
Updating /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor/Editor/UnityEditor.TreeEditor.dll - GUID: adebbd281f1a4ef3a30be7f21937e02f...
 done. [Time: 921.166016 ms] 
Updating /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/UnityEngine.UI.dll - GUID: f5f67c52d1564df4a8936ccd202a3bd8...
 done. [Time: 945.276978 ms] 
Reloading assemblies after forced synchronous recompile.
Begin MonoManager ReloadAssembly
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/UnityEngine.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/UnityEditor.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Unity.Locator.dll (this message is harmless)
Registering custom dll's ...
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/AndroidPlayer/UnityEditor.Android.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/TizenPlayer/UnityEditor.Tizen.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/STVPlayer/UnityEditor.SamsungTV.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WebGLSupport/UnityEditor.WebGL.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/LinuxStandaloneSupport/UnityEditor.LinuxStandalone.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WindowsStandaloneSupport/UnityEditor.WindowsStandalone.Extensions.dll
Register platform support module: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/MacStandaloneSupport/UnityEditor.OSXStandalone.Extensions.dll
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/System.Core.dll (this message is harmless)
Registered in 1.507139 seconds.
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PackageManager/Unity/PackageManager/5.3.5/Unity.PackageManager.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PackageManager/Unity/PackageManager/5.3.5/Unity.PackageManager.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements/Editor/UnityEditor.Advertisements.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements/Editor/UnityEditor.Advertisements.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/nunit.framework.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/nunit.framework.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/UnityEditor.EditorTestsRunner.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/UnityEditor.EditorTestsRunner.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/UnityEngine.UI.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/UnityEngine.UI.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/Editor/UnityEditor.UI.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/Editor/UnityEditor.UI.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/UnityEngine.Networking.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/UnityEngine.Networking.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/Editor/UnityEditor.Networking.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/Editor/UnityEditor.Networking.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor/Editor/UnityEditor.TreeEditor.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor/Editor/UnityEditor.TreeEditor.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/UnityEditor.Graphs.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/UnityEditor.Graphs.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/AndroidPlayer/UnityEditor.Android.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/AndroidPlayer/UnityEditor.Android.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/TizenPlayer/UnityEditor.Tizen.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/TizenPlayer/UnityEditor.Tizen.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/STVPlayer/UnityEditor.SamsungTV.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/STVPlayer/UnityEditor.SamsungTV.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WebGLSupport/UnityEditor.WebGL.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WebGLSupport/UnityEditor.WebGL.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/LinuxStandaloneSupport/UnityEditor.LinuxStandalone.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/LinuxStandaloneSupport/UnityEditor.LinuxStandalone.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WindowsStandaloneSupport/UnityEditor.WindowsStandalone.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WindowsStandaloneSupport/UnityEditor.WindowsStandalone.Extensions.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/MacStandaloneSupport/UnityEditor.OSXStandalone.Extensions.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/MacStandaloneSupport/UnityEditor.OSXStandalone.Extensions.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/UnityEditor.EditorTestsRunner.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/UnityEditor.EditorTestsRunner.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/Editor/UnityEditor.Networking.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/Editor/UnityEditor.Networking.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/nunit.framework.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/nunit.framework.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/Editor/UnityEditor.UI.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/Editor/UnityEditor.UI.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/UnityEngine.Networking.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/UnityEngine.Networking.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements/Editor/UnityEditor.Advertisements.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements/Editor/UnityEditor.Advertisements.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor/Editor/UnityEditor.TreeEditor.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor/Editor/UnityEditor.TreeEditor.dll into Unity Child Domain
Non platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/UnityEngine.UI.dll (this message is harmless)
Loading /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/UnityEngine.UI.dll into Unity Child Domain
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/nunit.core.interfaces.dll (this message is harmless)
Refreshing native plugins compatible for Editor in 233.22 ms, found 0 plugins.
Preloading 0 native plugins for Editor in 0.00 ms.
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Unity.DataContract.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Mono.Cecil.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/UnityScript.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Unity.SerializationLogic.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/ICSharpCode.NRefactory.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/System.Xml.Linq.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/Unity.IvyParser.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Managed/nunit.core.dll (this message is harmless)
Mono: successfully reloaded assembly
- Completed reload, in  3.775 seconds
Initializing Unity.PackageManager (PackageManager) v5.3.5 for Unity v5.3.5f1
Setting Android v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/AndroidPlayer
Setting StandaloneLinux v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/LinuxStandaloneSupport
Setting StandaloneOSXIntel v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/MacStandaloneSupport
Setting SamsungTV v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/STVPlayer
Setting Tizen v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/TizenPlayer
Setting WebGL v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WebGLSupport
Setting StandaloneWindows v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/PlaybackEngines/WindowsStandaloneSupport
Setting Advertisements v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements
  UnityEngine.Advertisements.dll (Extension) GUID: 739bbd9f364b4268874f9fd86ab3beef
  Editor/UnityEditor.Advertisements.dll (Extension) GUID: 97decbdab0634cdd991f8d23ddf0dead
Setting EditorTestsRunner v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner
  Editor/nunit.framework.dll (Extension) GUID: 7cbab2be89b54486bbd23a6fe637d30e
  Editor/UnityEditor.EditorTestsRunner.dll (Extension) GUID: 3c0ad459c1534645b5d603b7cc258f97
Setting GUISystem v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem
  UnityEngine.UI.dll (Extension) GUID: f5f67c52d1564df4a8936ccd202a3bd8
  Editor/UnityEditor.UI.dll (Extension) GUID: 80a3616ca19596e4da0f10f14d241e9f
Setting UNetHLAPI v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking
  UnityEngine.Networking.dll (Extension) GUID: 870353891bb340e2b2a9c8707e7419ba
  Editor/UnityEditor.Networking.dll (Extension) GUID: 5f32cd94baa94578a686d4b9d6b660f7
Setting TreeEditor v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor
  Editor/UnityEditor.TreeEditor.dll (Extension) GUID: adebbd281f1a4ef3a30be7f21937e02f
Setting UnityAnalytics v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/UnityAnalytics
  UnityEngine.Analytics.dll (Extension) GUID: 852E56802EB941638ACBB491814497B0
Setting UnityPurchasing v5.3.5 for Unity v5.3.5f1 to /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/UnityPurchasing
  UnityEngine.Purchasing.dll (Extension) GUID: 8E0CD8ED44D4412CBE0642067ABC9E44
Registering platform support modules:
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/Boo.Lang.Compiler.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/Boo.Lang.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/Boo.Lang.Parser.dll (this message is harmless)
Platform assembly: /nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/Mono/lib/mono/2.0/UnityScript.Lang.dll (this message is harmless)
Registered platform support modules in: 0.0425006s.
Native extension for OSXStandalone target not found
Native extension for WindowsStandalone target not found
Native extension for LinuxStandalone target not found
Native extension for WebGL target not found
Native extension for SamsungTV target not found
Native extension for Tizen target not found
Native extension for Android target not found
Unloading 37 Unused Serialized files (Serialized files now loaded: 0)
System memory in use before: 7.1 MB.
System memory in use after: 7.1 MB.

Unloading 22 unused Assets to reduce memory usage. Loaded Objects now: 429.
Total: 0.804000 ms (FindLiveObjects: 0.038000 ms CreateObjectMapping: 0.007000 ms MarkObjects: 0.697000 ms  DeleteObjects: 0.062000 ms)

Refreshing native plugins compatible for Editor in 235.96 ms, found 0 plugins.
Preloading 0 native plugins for Editor in 0.00 ms.

----- Total AssetImport time: 25.797318s, AssetImport time: 21.202040s, Asset hashing: 0.000000s [0 B, 0.000000 mb/s]

Warming cache for 29 main assets: 0.017115 seconds elapsed
Initializing Unity extensions:
 '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/UnityAnalytics/UnityEngine.Analytics.dll' 
 '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/UnityEngine.UI.dll' 
 '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/Editor/UnityEditor.Networking.dll' 
 '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/TreeEditor/Editor/UnityEditor.TreeEditor.dll' 
 '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/UnityEditor.EditorTestsRunner.dll' 
 '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Networking/UnityEngine.Networking.dll' 
 '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements/Editor/UnityEditor.Advertisements.dll' 
 '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/GUISystem/Editor/UnityEditor.UI.dll' 
 '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/UnityPurchasing/UnityEngine.Purchasing.dll' 
 '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/EditorTestsRunner/Editor/nunit.framework.dll' 
 '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/Data/UnityExtensions/Unity/Advertisements/UnityEngine.Advertisements.dll' 
Unloading 13 Unused Serialized files (Serialized files now loaded: 0)
System memory in use before: 7.5 MB.
System memory in use after: 7.5 MB.

Unloading 1 unused Assets to reduce memory usage. Loaded Objects now: 503.
Total: 1.979000 ms (FindLiveObjects: 1.200000 ms CreateObjectMapping: 0.006000 ms MarkObjects: 0.763000 ms  DeleteObjects: 0.010000 ms)

ERROR: ld.so: object '/nix/store/hknrralbfvqbpm269yry0ypc57vwcvfr-unity-editor-5.3.5f1/opt/Unity/Editor/libunity-nosuid.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
Launched and connected shader compiler UnityShaderCompiler after 0.010000 seconds


Importing game controller configs
Parsing config 03000000ba2200002010000001010000,Jess Technology USB Game Controller,a:b2,b:b1,back:b8,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:,leftshoulder:b4,lefttrigger:b6,leftx:a0,lefty:a1,rightshoulder:b5,righttrigger:b7,rightx:a3,righty:a2,start:b9,x:b3,y:b0,
Searching for joysticks with GUID 03000000ba2200002010000001010000
Parsing config 030000006d04000018c2000010010000,Logitech RumblePad 2,a:b1,b:b2,y:b3,x:b0,start:b9,back:b8,leftstick:b10,rightstick:b11,leftshoulder:b4,rightshoulder:b5,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b6,righttrigger:b7,030000006d04000019c2000010010000,Logitech Cordless RumblePad 2,a:b1,b:b2,back:b8,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:,leftshoulder:b4,leftstick:b10,lefttrigger:b6,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b11,righttrigger:b7,rightx:a2,righty:a3,start:b9,x:b0,y:b3,
Searching for joysticks with GUID 030000006d04000018c2000010010000
Parsing config 030000006d0400001dc2000014400000,Logitech F310 Gamepad,a:b0,b:b1,back:b6,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000006d0400001dc2000014400000
Parsing config 030000006d0400001ec2000020200000,Logitech F510 Gamepad,a:b0,b:b1,back:b6,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000006d0400001ec2000020200000
Parsing config 030000006d04000019c2000011010000,Logitech F710 Gamepad (DInput),a:b1,b:b2,back:b8,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,leftshoulder:b4,leftstick:b10,lefttrigger:b6,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b11,righttrigger:b7,rightx:a2,righty:a3,start:b9,x:b0,y:b3,
Searching for joysticks with GUID 030000006d04000019c2000011010000
Parsing config 030000006d0400001fc2000005030000,Logitech F710 Gamepad (XInput),a:b0,b:b1,back:b6,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000006d0400001fc2000005030000
Parsing config 030000004c0500006802000011010000,PS3 Controller (USB),a:b14,b:b13,back:b0,dpdown:b6,dpleft:b7,dpright:b5,dpup:b4,guide:b16,leftshoulder:b10,leftstick:b1,lefttrigger:b8,leftx:a0,lefty:a1,rightshoulder:b11,rightstick:b2,righttrigger:b9,rightx:a2,righty:a3,start:b3,x:b15,y:b12,
Searching for joysticks with GUID 030000004c0500006802000011010000
Parsing config 030000004c050000c405000011010000,PS4 Controller (USB),a:b1,b:b2,back:b8,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b12,leftshoulder:b4,leftstick:b10,lefttrigger:a3,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b11,righttrigger:a4,rightx:a2,righty:a5,start:b9,x:b0,y:b3,
Searching for joysticks with GUID 030000004c050000c405000011010000
Parsing config 050000004c050000c405000000010000,PS4 Controller (Bluetooth),a:b1,b:b2,back:b8,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b12,leftshoulder:b4,leftstick:b10,lefttrigger:a3,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b11,righttrigger:a4,rightx:a2,righty:a5,start:b9,x:b0,y:b3,
Searching for joysticks with GUID 050000004c050000c405000000010000
Parsing config 03000000de280000ff11000001000000,Valve Streaming Gamepad,a:b0,b:b1,back:b6,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 03000000de280000ff11000001000000
Parsing config 030000005e0400008e02000014010000,X360 Controller (xpad),a:b0,b:b1,back:b6,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000005e0400008e02000014010000
Parsing config 030000005e0400008e02000010010000,X360 Controller,a:b0,b:b1,back:b6,dpdown:h0.4,dpleft:h0.8,dpright:h0.2,dpup:h0.1,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000005e0400008e02000010010000
Parsing config 030000005e0400001907000000010000,X360 Wireless Controller,a:b0,b:b1,back:b6,dpdown:b14,dpleft:b11,dpright:b12,dpup:b13,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000005e0400001907000000010000
Parsing config 030000005e0400009102000007010000,X360 Wireless Controller,a:b0,b:b1,back:b6,dpdown:b14,dpleft:b11,dpright:b12,dpup:b13,guide:b8,leftshoulder:b4,leftstick:b9,lefttrigger:a2,leftx:a0,lefty:a1,rightshoulder:b5,rightstick:b10,righttrigger:a5,rightx:a3,righty:a4,start:b7,x:b2,y:b3,
Searching for joysticks with GUID 030000005e0400009102000007010000
Parsing config 060000004c0500006802000000010000,PS3 Controller (Bluetooth),a:b14,b:b13,y:b12,x:b15,start:b3,guide:b16,back:b0,leftstick:b1,rightstick:b2,leftshoulder:b10,rightshoulder:b11,dpup:b4,dpleft:b7,dpdown:b6,dpright:b5,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b8,righttrigger:b9,
Searching for joysticks with GUID 060000004c0500006802000000010000
Parsing config 030000008f0e00001200000010010000,GreenAsia Inc. USB Wireless 2.4GHz Gamepad,a:b2,b:b1,y:b0,x:b3,start:b9,guide:,back:b8,leftstick:b10,rightstick:b11,leftshoulder:b6,rightshoulder:b7,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b4,righttrigger:b5,
Searching for joysticks with GUID 030000008f0e00001200000010010000
Parsing config 030000004f04000009d0000000010000,Thrustmaster Run'N' Drive Wireless PS3,a:b1,b:b2,x:b0,y:b3,start:b9,guide:b12,back:b8,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftshoulder:b4,rightshoulder:b5,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b6,righttrigger:b7,
Searching for joysticks with GUID 030000004f04000009d0000000010000
Parsing config 030000004f04000008d0000000010000,Thrustmaster Run'N' Drive Wireless,a:b1,b:b2,x:b0,y:b3,start:b9,back:b8,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftshoulder:b4,rightshoulder:b5,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a5,lefttrigger:b6,righttrigger:b7,
Searching for joysticks with GUID 030000004f04000008d0000000010000
Parsing config 03000000100800000100000010010000,Twin USB PS2 Adapter,a:b2,b:b1,y:b0,x:b3,start:b9,guide:,back:b8,leftstick:b10,rightstick:b11,leftshoulder:b6,rightshoulder:b7,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a3,righty:a2,lefttrigger:b4,righttrigger:b5,
Searching for joysticks with GUID 03000000100800000100000010010000
Parsing config 03000000a306000023f6000011010000,Saitek Cyborg V.1 Game Pad,a:b1,b:b2,y:b3,x:b0,start:b9,guide:b12,back:b8,leftstick:b10,rightstick:b11,leftshoulder:b4,rightshoulder:b5,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a4,lefttrigger:b6,righttrigger:b7,
Searching for joysticks with GUID 03000000a306000023f6000011010000
Parsing config 030000004f04000020b3000010010000,Thrustmaster 2 in 1 DT,a:b0,b:b2,y:b3,x:b1,start:b9,guide:,back:b8,leftstick:b10,rightstick:b11,leftshoulder:b4,rightshoulder:b6,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b5,righttrigger:b7,
Searching for joysticks with GUID 030000004f04000020b3000010010000
Parsing config 030000004f04000023b3000000010000,Thrustmaster Dual Trigger 3-in-1,x:b0,a:b1,b:b2,y:b3,back:b8,start:b9,dpleft:h0.8,dpdown:h0.0,dpdown:h0.4,dpright:h0.0,dpright:h0.2,dpup:h0.0,dpup:h0.1,leftshoulder:h0.0,leftshoulder:b4,lefttrigger:b6,rightshoulder:b5,righttrigger:b7,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a5,
Searching for joysticks with GUID 030000004f04000023b3000000010000
Parsing config 030000008f0e00000300000010010000,GreenAsia Inc. USB Joystick,x:b3,a:b2,b:b1,y:b0,back:b8,start:b9,dpleft:h0.8,dpdown:h0.0,dpdown:h0.4,dpright:h0.0,dpright:h0.2,dpup:h0.0,dpup:h0.1,leftshoulder:h0.0,leftshoulder:b6,lefttrigger:b4,rightshoulder:b7,righttrigger:b5,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a3,righty:a2,
Searching for joysticks with GUID 030000008f0e00000300000010010000
Parsing config 030000006d04000016c2000010010000,Logitech Dual Action,x:b0,a:b1,b:b2,y:b3,back:b8,start:b9,dpleft:h0.8,dpdown:h0.0,dpdown:h0.4,dpright:h0.0,dpright:h0.2,dpup:h0.0,dpup:h0.1,leftshoulder:h0.0,dpup:h0.1,leftshoulder:h0.0,leftshoulder:b4,lefttrigger:b6,rightshoulder:b5,righttrigger:b7,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a3,
Searching for joysticks with GUID 030000006d04000016c2000010010000
Parsing config 03000000260900008888000000010000,GameCube,a:b0,b:b2,y:b3,x:b1,start:b7,leftshoulder:,rightshoulder:b6,dpup:h0.1,dpleft:h0.8,rightstick:,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:a4,righttrigger:a5,
Searching for joysticks with GUID 03000000260900008888000000010000
Parsing config 030000006d04000011c2000010010000,Logitech WingMan Cordless RumblePad,a:b0,b:b1,y:b4,x:b3,start:b8,guide:b5,back:b2,leftshoulder:b6,rightshoulder:b7,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a3,righty:a4,lefttrigger:b9,righttrigger:b10,
Searching for joysticks with GUID 030000006d04000011c2000010010000
Parsing config 05000000d6200000ad0d000001000000,Moga Pro,a:b0,b:b1,y:b3,x:b2,start:b6,leftstick:b7,rightstick:b8,leftshoulder:b4,rightshoulder:b5,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:a5,righttrigger:a4,
Searching for joysticks with GUID 05000000d6200000ad0d000001000000
Parsing config 0300000000f000000300000000010000,RetroUSB.com RetroPad,a:b1,b:b5,x:b0,y:b4,back:b2,start:b3,leftshoulder:b6,rightshoulder:b7,leftx:a0,lefty:a1,
Searching for joysticks with GUID 0300000000f000000300000000010000
Parsing config 030000006f0e00001f01000000010000,Generic X-Box pad,x:b2,a:b0,b:b1,y:b3,back:b6,guide:b8,start:b7,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,dpup:h0.1,leftshoulder:b4,lefttrigger:a2,rightshoulder:b5,righttrigger:a5,leftstick:b9,rightstick:b10,leftx:a0,lefty:a1,rightx:a3,righty:a4,
Searching for joysticks with GUID 030000006f0e00001f01000000010000
Parsing config 03000000280400000140000000010000,Gravis GamePad Pro USB,x:b0,a:b1,b:b2,y:b3,back:b8,start:b9,leftshoulder:b4,lefttrigger:b6,rightshoulder:b5,righttrigger:b7,leftx:a0,lefty:a1,
Searching for joysticks with GUID 03000000280400000140000000010000
Parsing config 030000005e0400008902000021010000,Microsoft X-Box pad v2 (US),platform:Linux,x:b3,a:b0,b:b1,y:b4,back:b6,start:b7,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,dpup:h0.1,leftshoulder:b5,lefttrigger:a2,rightshoulder:b2,righttrigger:a5,leftstick:b8,rightstick:b9,leftx:a0,lefty:a1,rightx:a3,righty:a4,
Searching for joysticks with GUID 030000005e0400008902000021010000
Parsing config 030000006f0e00001e01000011010000,Rock Candy Gamepad for PS3,platform:Linux,a:b1,b:b2,x:b0,y:b3,back:b8,start:b9,guide:b12,leftshoulder:b4,rightshoulder:b5,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b6,righttrigger:b7,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,
Searching for joysticks with GUID 030000006f0e00001e01000011010000
Parsing config 030000008916000000fd000024010000,Razer Onza Tournament,a:b0,b:b1,y:b3,x:b2,start:b7,guide:b8,back:b6,leftstick:b9,rightstick:b10,leftshoulder:b4,rightshoulder:b5,dpup:b13,dpleft:b11,dpdown:b14,dpright:b12,leftx:a0,lefty:a1,rightx:a3,righty:a4,lefttrigger:a2,righttrigger:a5,
Searching for joysticks with GUID 030000008916000000fd000024010000
Parsing config 030000004f04000000b3000010010000,Thrustmaster Firestorm Dual Power,a:b0,b:b2,y:b3,x:b1,start:b10,guide:b8,back:b9,leftstick:b11,rightstick:b12,leftshoulder:b4,rightshoulder:b6,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b5,righttrigger:b7,
Searching for joysticks with GUID 030000004f04000000b3000010010000
Parsing config 03000000250900000500000000010000,Sony PS2 pad with SmartJoy adapter,a:b2,b:b1,y:b0,x:b3,start:b8,back:b9,leftstick:b10,rightstick:b11,leftshoulder:b6,rightshoulder:b7,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b4,righttrigger:b5,
Searching for joysticks with GUID 03000000250900000500000000010000
Parsing config 03000000790000000600000010010000,DragonRise Inc. Generic USB Joystick,x:b3,a:b2,b:b1,y:b0,back:b8,start:b9,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,dpup:h0.1,leftshoulder:b4,lefttrigger:b6,rightshoulder:b5,righttrigger:b7,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a3,righty:a4,
Searching for joysticks with GUID 03000000790000000600000010010000
Parsing config 03000000666600000488000000010000,Super Joy Box 5 Pro,a:b2,b:b1,x:b3,y:b0,back:b9,start:b8,leftshoulder:b6,rightshoulder:b7,leftstick:b10,rightstick:b11,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b4,righttrigger:b5,dpup:b12,dpleft:b15,dpdown:b14,dpright:b13,
Searching for joysticks with GUID 03000000666600000488000000010000
Parsing config 05000000362800000100000002010000,OUYA Game Controller,a:b0,b:b3,dpdown:b9,dpleft:b10,dpright:b11,dpup:b8,guide:b14,leftshoulder:b4,leftstick:b6,lefttrigger:a2,leftx:a0,lefty:a1,platform:Linux,rightshoulder:b5,rightstick:b7,righttrigger:a5,rightx:a3,righty:a4,x:b1,y:b2,
Searching for joysticks with GUID 05000000362800000100000002010000
Parsing config 05000000362800000100000003010000,OUYA Game Controller,a:b0,b:b3,dpdown:b9,dpleft:b10,dpright:b11,dpup:b8,guide:b14,leftshoulder:b4,leftstick:b6,lefttrigger:a2,leftx:a0,lefty:a1,platform:Linux,rightshoulder:b5,rightstick:b7,righttrigger:a5,rightx:a3,righty:a4,x:b1,y:b2,
Searching for joysticks with GUID 05000000362800000100000003010000
Parsing config 030000008916000001fd000024010000,Razer Onza Classic Edition,platform:Linux,x:b2,a:b0,b:b1,y:b3,back:b6,guide:b8,start:b7,dpleft:b11,dpdown:b14,dpright:b12,dpup:b13,leftshoulder:b4,lefttrigger:a2,rightshoulder:b5,righttrigger:a5,leftstick:b9,rightstick:b10,leftx:a0,lefty:a1,rightx:a3,righty:a4,
Searching for joysticks with GUID 030000008916000001fd000024010000
Parsing config 030000005e040000d102000001010000,Microsoft X-Box One pad,platform:Linux,x:b2,a:b0,b:b1,y:b3,back:b6,guide:b8,start:b7,dpleft:h0.8,dpdown:h0.0,dpdown:h0.4,dpright:h0.0,dpright:h0.2,dpup:h0.0,dpup:h0.1,leftshoulder:h0.0,leftshoulder:b4,lefttrigger:a2,rightshoulder:b5,righttrigger:a5,leftstick:b9,rightstick:b10,leftx:a0,lefty:a1,rightx:a3,righty:a4,
Searching for joysticks with GUID 030000005e040000d102000001010000
Parsing config 03000000790000001100000010010000,RetroLink Saturn Classic Controller,platform:Linux,x:b3,a:b0,b:b1,y:b4,back:b5,guide:b2,start:b8,leftshoulder:b6,rightshoulder:b7,leftx:a0,lefty:a1,
Searching for joysticks with GUID 03000000790000001100000010010000
Parsing config 050000007e0500003003000001000000,Nintendo Wii U Pro Controller,platform:Linux,a:b0,b:b1,x:b3,y:b2,back:b8,start:b9,guide:b10,leftshoulder:b4,rightshoulder:b5,leftstick:b11,rightstick:b12,leftx:a0,lefty:a1,rightx:a2,righty:a3,lefttrigger:b6,righttrigger:b7,dpup:b13,dpleft:b15,dpdown:b14,dpright:b16,
Searching for joysticks with GUID 050000007e0500003003000001000000
Parsing config 030000005e0400008e02000004010000,Microsoft X-Box 360 pad,platform:Linux,a:b0,b:b1,x:b2,y:b3,back:b6,start:b7,guide:b8,leftshoulder:b4,rightshoulder:b5,leftstick:b9,rightstick:b10,leftx:a0,lefty:a1,rightx:a3,righty:a4,lefttrigger:a2,righttrigger:a5,dpup:h0.1,dpleft:h0.8,dpdown:h0.4,dpright:h0.2,
Searching for joysticks with GUID 030000005e0400008e02000004010000
[0409/170444:ERROR:browser_main_loop.cc(207)] GLib-GObject: invalid unclassed pointer in cast to 'GtkWidget'
[0409/170444:ERROR:browser_main_loop.cc(207)] Gtk: IA__gtk_widget_get_window: assertion 'GTK_IS_WIDGET (widget)' failed
Refresh: detecting if any assets need to be imported or removed ... Refresh: elapses 0.000283 seconds (Nothing changed)
Receiving unhandled NULL exception
Launching bug reporter
#0  0x007ffc15156a00 in funlockfile
#1  0x007ffc15156fa8 in (Unknown)
Lying about chrome-sandbox access rights...
/home/builduser/buildslave/unity/build/Editor/Platform/Linux/UsbDevices.cpp:UsbDevicesQuery
/home/builduser/buildslave/unity/build/Editor/Platform/Linux/UndoPlatformDependent.cpp:SetUndoMenuNamePlatformDependent
This application failed to start because it could not find or load the Qt platform plugin "xcb".

Available platform plugins are: xcb.

Reinstalling the application may fix this problem.
```

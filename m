From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch: "failed to initialize update status ui, or create initial window"
Date: Fri, 30 Dec 2016 23:24:51 +0000
Message-ID: <21532.c269834437@nixpkgs.nixlore.dev>
In-Reply-To: <21532@nixpkgs.nixlore.dev>
References: <21532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21532#issuecomment-269834437
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was partially solved by running `xhost +`. I then got the following error:
```
STEAM_RUNTIME has been set by the user to: /steamrt
Installing breakpad exception handler for appid(steam)/version(0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
ILocalize::AddFile() failed to load file "public/steambootstrapper_english.txt".
[2016-12-30 23:20:48] Startup - updater built Nov 17 2015 12:33:46
[2016-12-30 23:20:48] Verifying installation...
[2016-12-30 23:20:48] Unable to read and verify install manifest /home/siddharthist/.local/share/Steam/package/steam_client_ubuntu12.installed
[2016-12-30 23:20:48] Verification complete
[2016-12-30 23:20:48] Downloading Update...
[2016-12-30 23:20:48] Checking for available update...
[2016-12-30 23:20:48] Package file tenfoot_misc_all.zip.008ed314d467eecacba58d188fdf082d23f264d2 missing or incorrect size
[2016-12-30 23:20:48] Package file tenfoot_dicts_all.zip.87bb49891925214df2d745e12a53518fd2ea86f0 missing or incorrect size
[2016-12-30 23:20:48] Package file tenfoot_fonts_all.zip.vz.7673e4cd32b6752bc621d8bc1a7118a9af19b64a_12077027 missing or incorrect size
[2016-12-30 23:20:48] Package file tenfoot_ambientsounds_all.zip.12963b9dbc3d331e26559cc2d323ca0661942b6b missing or incorrect size
[2016-12-30 23:20:48] Package file tenfoot_sounds_all.zip.vz.ffef2b2fc386819a842ea79484b966a937c2ca7e_1209792 missing or incorrect size
[2016-12-30 23:20:48] Package file tenfoot_images_all.zip.vz.4dd7ec77bcc12bd233175671226254d848147ec5_28235541 missing or incorrect size
[2016-12-30 23:20:48] Package file tenfoot_all.zip.vz.53a00bf41c609500c98cf5d2ef6bd1c1087f4691_2229371 missing or incorrect size
[2016-12-30 23:20:48] Package file resources_misc_all.zip.vz.6596f073f874e66a5af7a41ca94e54e1b091fcb7_2030550 missing or incorrect size
[2016-12-30 23:20:48] Package file resources_all.zip.vz.e4473120a4f4551fe56a1c0b4fb67259933019ea_5053566 missing or incorrect size
[2016-12-30 23:20:48] Package file strings_en_all.zip.vz.430ef651da87a856d87cc1ae9df73b255b53d33d_85768 missing or incorrect size
[2016-12-30 23:20:48] Package file strings_all.zip.vz.7fb608e8bee52eaa93413f066c3aa984bcdc5388_2076553 missing or incorrect size
[2016-12-30 23:20:48] Package file remoteui_all.zip.vz.36b190ff2ea81b6665e7a2bcc98d80c00a9a3517_141317 missing or incorrect size
[2016-12-30 23:20:48] Package file public_all.zip.vz.76d8ac3a090957ead723cef674260b24184fa047_830003 missing or incorrect size
[2016-12-30 23:20:48] Package file bins_ubuntu12.zip.vz.21c1b9865c141a954691e8a4558daa45ee5713ee_16145116 missing or incorrect size
[2016-12-30 23:20:48] Package file bins_pub_ubuntu12.zip.vz.207fdba7daab5691c3355ca74bde4eb63999ab34_9045857 missing or incorrect size
[2016-12-30 23:20:48] Package file bins_sdk_ubuntu12.zip.vz.1fabfcfbaee0698bf1d829ee4f6e9e6cf0c7d76d_9967139 missing or incorrect size
[2016-12-30 23:20:48] Package file bins_codecs_ubuntu12.zip.vz.84b14918e1591ffd02e819b8f7fc79315dbedb03_1832666 missing or incorrect size
[2016-12-30 23:20:48] Package file bins_misc_ubuntu12.zip.4c639ab22a1fe076ff2b705be55ee59f4c6b1122 missing or incorrect size
[2016-12-30 23:20:48] Package file webkit_ubuntu12.zip.vz.4b0455063e3d8b3fe37e2661246835dc4c7d4eaa_42558341 missing or incorrect size
[2016-12-30 23:20:48] Package file miles_ubuntu12.zip.vz.599a10fccbf9ff26130449b95173fbe0cd244549_299828 missing or incorrect size
[2016-12-30 23:20:48] Package file sdl2_ubuntu12.zip.vz.557cbdb00758307b2f34f194fca24bb767ce5bae_270715 missing or incorrect size
[2016-12-30 23:20:48] Package file steam_ubuntu12.zip.vz.f88d31355cb1eb797f4a3bcd268c883701f47f02_1386085 missing or incorrect size
[2016-12-30 23:20:48] Package file runtime_part0_ubuntu12.zip.35d62c2980b8e48d487140919593c82ae5c4a722 missing or incorrect size
[2016-12-30 23:20:48] Package file runtime_part1_ubuntu12.zip.fac99f2e6dbe5e4463336b8269942905848f3e26 missing or incorrect size
[2016-12-30 23:20:48] Downloading update (0 of 266,311 KB)...
[2016-12-30 23:20:48] Downloading update (651 of 266,311 KB)...
[2016-12-30 23:20:49] Downloading update (1,689 of 266,311 KB)...
[2016-12-30 23:20:49] Downloading update (3,375 of 266,311 KB)...
[2016-12-30 23:20:49] Downloading update (5,253 of 266,311 KB)...
[2016-12-30 23:20:49] Downloading update (7,171 of 266,311 KB)...
[2016-12-30 23:20:50] Downloading update (9,036 of 266,311 KB)...
[2016-12-Installing breakpad exception handler for appid(steam)/version(1.0)
30 23:20:50] Downloading update (11,163 of 266,311 KB)...
[2016-12-30 23:20:50] Downloading update (13,511 of 266,311 KB)...
[2016-12-30 23:20:50] Downloading update (15,576 of 266,311 KB)...
[2016-12-30 23:20:51] Downloading update (17,824 of 266,311 KB)...
[2016-12-30 23:20:51] Downloading update (19,864 of 266,311 KB)...
[2016-12-30 23:21:52] Downloading update (261,363 of 266,311 KB)...
[2016-12-30 23:21:52] DownloadinInstalling breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
Installing breakpad exception handler for appid(steam)/version(1.0)
g update (262,021 of 266,311 KB)...
[2016-12-30 23:21:53] Downloading update (262,740 of 266,311 KB)...
[2016-12-30 23:21:53] Downloading update (263,454 of 266,311 KB)...
[2016-12-30 23:21:53] Downloading update (264,130 of 266,311 KB)...
[2016-12-30 23:21:53] Downloading update (264,799 of 266,311 KB)...
[2016-12-30 23:21:54] Downloading update (265,447 of 266,311 KB)...
[2016-12-30 23:21:54] Downloading update (266,158 of 266,311 KB)...
[2016-12-30 23:21:54] Downloading update (266,311 of 266,311 KB)...
[2016-12-30 23:21:54] Download Complete.
[2016-12-30 23:21:54] uninstalled manifest found in /home/siddharthist/.local/share/Steam/package/steam_client_ubuntu12 (1).
[2016-12-30 23:21:54] Extracting package...
[2016-12-30 23:22:05] Installing update...
[2016-12-30 23:22:06] Cleaning up...
[2016-12-30 23:22:06] Update complete, launching...
[2016-12-30 23:22:06] Shutdown
Restarting Steam by request...
Running Steam on nixos 17.03pre97896.d15c62a 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Error: You are missing the following 32-bit libraries, and Steam may not run:
libGL.so.1
Error:
You are missing the following 32-bit libraries, and Steam may not run:
libGL.so.1
```
which I think I saw on another issue. I'll keep digging.

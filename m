From: "dustinlacewell" <dustinlacewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: add mono build
Date: Wed, 02 Jun 2021 12:10:14 +0000
Message-ID: <42160.c852973692@nixpkgs.nixlore.dev>
In-Reply-To: <42160@nixpkgs.nixlore.dev>
References: <42160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42160#issuecomment-852973692
X-GitHub-Login: dustinlacewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the above I'm getting:
```
$ godot-mono                                                                                                                               ~
/nix/store/7hqwsi7ky392fa48f7mvbflrphaq8yyr-godot-mono-unwrapped/Godot_v3.3.2-stable_mono_x11_64/Godot_v3.3.2-stable_mono_x11.64: error while loading shared libraries: libXext.so.6: cannot open shared object file: No such file or directory
```

**edit** just add xorg.libXext
 
**edit 2** Actually, building any C# project results in an MSBuild failure:

```
Running: "/nix/var/nix/profiles/default/bin/dotnet" msbuild "/home/ldlework/src/godot/Pong with C#/Pong with C#.sln" /restore /t:Build "/p:Configuration=Debug" /v:normal "/l:GodotTools.BuildLogger.GodotBuildLogger,/nix/store/7hqwsi7ky392fa48f7mvbflrphaq8yyr-godot-mono-unwrapped/Godot_v3.3.2-stable_mono_x11_64/GodotSharp/Tools/GodotTools.BuildLogger.dll;/home/ldlework/.local/share/godot/mono/build_logs/4cc9be882753cd867f0580d8a3ae7aba_Debug" /p:GodotTargetPlatform=x11
/nix/var/nix/profiles/default/bin/dotnet: relocation error: /usr/lib/libc.so.6: symbol _dl_fatal_printf version GLIBC_PRIVATE not defined in file ld-linux-x86-64.so.2 with link time reference
```

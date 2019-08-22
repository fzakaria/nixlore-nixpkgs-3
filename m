From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dolphin-emu fixes and updates
Date: Thu, 22 Aug 2019 07:11:59 +0000
Message-ID: <67235.rc316526594@nixpkgs.nixlore.dev>
In-Reply-To: <67235.patch.c793e0a96181@nixpkgs.nixlore.dev>
References: <67235@nixpkgs.nixlore.dev> <67235.patch.c793e0a96181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67235#discussion_r316526594
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
> @@ -66,18 +66,18 @@ in stdenv.mkDerivation rec {
>    postInstall = ''
>      cp -r ${desktopItem}/share/applications $out/share
>      ln -sf $out/bin/dolphin-emu $out/bin/dolphin-emu-master
> -  '' + stdenv.lib.optionalString stdenv.isLinux ''
> +  '' + lib.optionalString stdenv.isLinux ''
>      wrapProgram $out/bin/dolphin-emu-nogui \

Since this is being wrapped already `wrapQtAppsHook` is going to skip it since it only wraps elf executables.

What we can do is
```
qtWrapperArgs = lib.optionals stdenv.isLinux [
  "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
];
```

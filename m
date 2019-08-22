From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dolphin-emu fixes and updates
Date: Thu, 22 Aug 2019 07:17:05 +0000
Message-ID: <67235.rc316528203@nixpkgs.nixlore.dev>
In-Reply-To: <67235.patch.c793e0a96181@nixpkgs.nixlore.dev>
References: <67235@nixpkgs.nixlore.dev> <67235.patch.c793e0a96181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67235#discussion_r316528203
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
> @@ -18,29 +18,29 @@ let
>      categories = "Game;Emulator;";
>      startupNotify = "false";
>    };
> -in stdenv.mkDerivation rec {
> +in mkDerivation rec {
>    name = "dolphin-emu-${version}";
>    version = "5.0-10751";

Please make sure to change the version when bumping the revision! The latest version number can be found on dolphin's website in the nightly builds. For the commit you specified, that version would be 5.0-10879

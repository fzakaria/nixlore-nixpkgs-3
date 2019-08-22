From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dolphin-emu fixes and updates
Date: Thu, 22 Aug 2019 07:15:38 +0000
Message-ID: <67235.rc316527772@nixpkgs.nixlore.dev>
In-Reply-To: <67235.patch.9e8a56d335db@nixpkgs.nixlore.dev>
References: <67235@nixpkgs.nixlore.dev> <67235.patch.9e8a56d335db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67235#discussion_r316527772
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/default.nix b/pkgs/misc/emulators/dolphin-emu/default.nix
> @@ -39,8 +43,8 @@ stdenv.mkDerivation rec {
>    meta = {
>      homepage = https://dolphin-emu.org/;
>      description = "Gamecube/Wii/Triforce emulator for x86_64 and ARMv8";
> -    license = stdenv.lib.licenses.gpl2Plus;
> -    maintainers = with stdenv.lib.maintainers; [ MP2E ];
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ MP2E ashkitten ];

Can we do `with lib;` at the `meta = {`?

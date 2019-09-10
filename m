From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphinEmu: fix broken build
Date: Tue, 10 Sep 2019 02:35:41 +0000
Message-ID: <68391.rc322530143@nixpkgs.nixlore.dev>
In-Reply-To: <68391.patch.4ece8498dc36@nixpkgs.nixlore.dev>
References: <68391@nixpkgs.nixlore.dev> <68391.patch.4ece8498dc36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68391#discussion_r322530143
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/default.nix b/pkgs/misc/emulators/dolphin-emu/default.nix
> @@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
>        name = "dolphin-emu-5.0-soundtouch-exception-fix.patch";
>        sha256 = "0yd3l46nja5qiknnl30ryad98f3v8911jwnr67hn61dzx2kwbbaw";
>      })
> +    # Fix build with gcc 8
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/games-team/dolphin-emu/raw/9b7b4aeac1b60dcf28bdcafbed6bc498b2aeb0ad/debian/patches/03_gcc8.patch";
> +      name = "03_gcc8.patch";
> +      sha256 = "0nmlvy4pfwqpfyf1ynk2mcag097prjgjf9wzp0ngyzsshad1l15n";

mismatches for me 
```
  wanted: sha256:0nmlvy4pfwqpfyf1ynk2mcag097prjgjf9wzp0ngyzsshad1l15n
  got:    sha256:1da95gb8c95kd5cjhdvg19cv2z863lj3va5gx3bqc7g8r36glqxr
```

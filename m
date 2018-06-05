From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradio: 3.7.11.1 -> 3.7.13.3
Date: Tue, 05 Jun 2018 06:06:46 +0000
Message-ID: <41431.rc192954791@nixpkgs.nixlore.dev>
In-Reply-To: <41431.rc192656677@nixpkgs.nixlore.dev>
References: <41431@nixpkgs.nixlore.dev> <41431.rc192656677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41431#discussion_r192954791
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtl-sdr/default.nix b/pkgs/applications/misc/rtl-sdr/default.nix
> @@ -26,7 +26,13 @@ stdenv.mkDerivation rec {
>      grep -q "Requires:" "$pcfile" && { echo "Upstream has added 'Requires:' in $(basename "$pcfile"); update nix expression."; exit 1; }
>      echo "Requires: libusb-1.0" >> "$pcfile"
>    '';
> -
> +  patches = lib.optionals stdenv.isDarwin [

Considering that the version didn't change, I assume the error is due to some Nix oddity. I can dig into it a bit more

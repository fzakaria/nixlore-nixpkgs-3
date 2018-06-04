From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnuradio: 3.7.11.1 -> 3.7.13.3
Date: Mon, 04 Jun 2018 08:09:30 +0000
Message-ID: <41431.rc192656677@nixpkgs.nixlore.dev>
In-Reply-To: <41431.patch.691596086f8c@nixpkgs.nixlore.dev>
References: <41431@nixpkgs.nixlore.dev> <41431.patch.691596086f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41431#discussion_r192656677
X-GitHub-Login: nlewo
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

Would it be possible/pertinent to open an upstream issue?

From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curaLulzbot: 15.02.1-1.03-5064 -> 3.6.18
Date: Sat, 13 Jul 2019 20:56:47 +0000
Message-ID: <61054.rc303218696@nixpkgs.nixlore.dev>
In-Reply-To: <61054.rc303207234@nixpkgs.nixlore.dev>
References: <61054@nixpkgs.nixlore.dev> <61054.rc303207234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61054#discussion_r303218696
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uranium/lulzbot.nix b/pkgs/development/python-modules/uranium/lulzbot.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [ python gettext ];
> +  propagatedBuildInputs = [ pyqt5 numpy scipy shapely libarcusLulzbot ];
> +  nativeBuildInputs = [ cmake doxygen ];
> +
> +  patches = [
> +    # Qt 5.12+ support; see https://code.alephobjects.com/rU70b73ba0a270799b9eacf78e400aa8b8ab3fb2ee
> +    (fetchurl {
> +      url = "https://code.alephobjects.com/file/data/bwlg4bwkv4zzqaju4dyi/PHID-FILE-gmlyi636lqqw5ja2il3v/file?diff=1";

Well, that's disappointing. If I navigate to the same address now I get the URL https://code.alephobjects.com/file/data/l4x4gxrrqorjwh6twrr2/PHID-FILE-lgeooxasr6hwfqtdzvoo/file?diff=1 -- but my guess is that that one isn't going to be any more stable.

Might just fold it into the source tree. Thank you for checking!

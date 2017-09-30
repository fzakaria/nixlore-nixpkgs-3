From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unicode: init at 2.5
Date: Sat, 30 Sep 2017 01:36:11 +0000
Message-ID: <29891.rc141994110@nixpkgs.nixlore.dev>
In-Reply-To: <29891.patch.be1209918bef@nixpkgs.nixlore.dev>
References: <29891@nixpkgs.nixlore.dev> <29891.patch.be1209918bef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29891#discussion_r141994110
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/unicode/default.nix b/pkgs/tools/misc/unicode/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "garabik";
> +    repo = "unicode";
> +    rev = "v${version}";
> +    sha256 = "0vg1zshlzgdva8gzw6fya28fc4jhypjkj743x3q0yabx6934k0g2";
> +  };
> +
> +  ucdtxt = fetchurl {
> +    url = http://www.unicode.org/Public/11.0.0/ucd/UnicodeData-11.0.0d1.txt;

I think it is better not to depend on not-yet-released Unicode data. I guess this file will be renamed `UnicodeData.txt` in the future, and this URL will break.

Related: there was a proposal at #29885 to move Unicode data to the separate package that other packages may depend on.

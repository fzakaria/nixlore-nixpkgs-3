From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/misc/cups/drivers: add brother mfcl3770cdw
Date: Sat, 25 Jan 2020 15:39:17 +0000
Message-ID: <55531.rc370939799@nixpkgs.nixlore.dev>
In-Reply-To: <55531.patch.64b2dc8039d3@nixpkgs.nixlore.dev>
References: <55531@nixpkgs.nixlore.dev> <55531.patch.64b2dc8039d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55531#discussion_r370939799
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    name = "${model}cupswrapper-${version}";
> +
> +    nativeBuildInputs = [ dpkg makeWrapper ];
> +
> +    unpackPhase = "dpkg-deb -x $src $out";
> +
> +    installPhase = ''
> +      basedir=${driver}/${reldir}

Here is a way to improve overridability:
```
inherit driver;
installPhase = ''
  basedir="$driver/${reldir}"
```

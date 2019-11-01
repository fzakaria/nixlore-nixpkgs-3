From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.23-Hotfix-2 -> 1.24-Hotfix1
Date: Fri, 01 Nov 2019 23:53:44 +0000
Message-ID: <72409.rc341785855@nixpkgs.nixlore.dev>
In-Reply-To: <72409.patch.17e7fb2fefd0@nixpkgs.nixlore.dev>
References: <72409@nixpkgs.nixlore.dev> <72409.patch.17e7fb2fefd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72409#discussion_r341785855
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/veracrypt/default.nix b/pkgs/applications/misc/veracrypt/default.nix
> @@ -4,12 +4,12 @@ with stdenv.lib;
> [...]
> -  minorVersion = "-Hotfix-2";
> +  version = "1.24";
> +  hotfix = "-Hotfix1";
>  
>    src = fetchurl {
> -    url = "https://launchpad.net/${pname}/trunk/${version}/+download/VeraCrypt_${version}${minorVersion}_Source.zip";
> -    sha256 = "229de81b2478cfa5fa73e74e60798a298cd616e9852b9f47b484c80bc2a2c259";
> +    url = "https://launchpad.net/${pname}/trunk/${version}${toLower hotfix}/+download/VeraCrypt_${version}${hotfix}_Source.tar.bz2";

Then:
```suggestion
    url = "https://launchpad.net/${pname}/trunk/${toLower version}/+download/VeraCrypt_${version}_Source.tar.bz2";
```

From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unityhub: init at 2.2.2
Date: Tue, 30 Jul 2019 23:01:52 +0000
Message-ID: <65391.rc308979389@nixpkgs.nixlore.dev>
In-Reply-To: <65391@nixpkgs.nixlore.dev>
References: <65391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65391#discussion_r308979389
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtinfo/default.nix b/pkgs/development/libraries/libtinfo/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  dontBuild = true;
> +  nativeBuildInputs = [ dpkg ];
> +  name = "libtinfo";
> +  version = "5.5.9";
> +  src = fetchurl {
> +    url = "http://ftp.de.debian.org/debian/pool/main/n/ncurses/libtinfo5_5.9+20140913-1+deb8u3_amd64.deb";

```suggestion
    url = "mirror://debian/pool/main/n/ncurses/libtinfo5_5.9+20140913-1+deb8u3_amd64.deb";
```

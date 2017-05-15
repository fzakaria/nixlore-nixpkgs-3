From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock-pixeled: init at 1.1.0
Date: Mon, 15 May 2017 13:30:10 +0000
Message-ID: <25761.rc116490111@nixpkgs.nixlore.dev>
In-Reply-To: <25761.patch.1deb1a30c881@nixpkgs.nixlore.dev>
References: <25761@nixpkgs.nixlore.dev> <25761.patch.1deb1a30c881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25761#discussion_r116490111
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/i3lock-pixeled/default.nix b/pkgs/misc/screensavers/i3lock-pixeled/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, pkgs, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "i3lock-pixeled-pkg-${version}";
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Ma27/i3lock-pixeled/archive/1.1.0.tar.gz";

You could prefer:

```nix
    url = "https://github.com/Ma27/i3lock-pixeled/archive/${version}.tar.gz";
```

for easier maintenance.

From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 18 Dec 2019 13:41:07 +0000
Message-ID: <75866.rc359347755@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.373c6ad893d4@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.373c6ad893d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r359347755
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspnav/default.nix b/pkgs/development/libraries/libspnav/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  buildInputs = [ libX11 ];
> +
> +  configureFlags = [ "--disable-debug"];
> +
> +  preInstall = "mkdir -p $out/{lib,include}";
> +
> +  meta = {

you can do `with stdenv.lib;` here, if you want to

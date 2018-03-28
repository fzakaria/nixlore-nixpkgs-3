From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Wed, 28 Mar 2018 13:49:23 +0000
Message-ID: <34296.rc177755391@nixpkgs.nixlore.dev>
In-Reply-To: <34296.rc170121266@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.rc170121266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r177755391
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchurl, buildPythonApplication
> +, misaka, werkzeug, ipaddr, configparser, html5lib_0_9999999 }:
> +
> +let
> +  misaka_1 = misaka.overridePythonAttrs (old: rec {
> +    version = "1.0.2";
> +    name = "${old.pname}-${version}";

I don't understand this. Should I redefine pname like this and use pname instead of old.pname?
```
pname = old.pname;
```

Or should I omit redefining `name` entirely?

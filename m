From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Tue, 03 Apr 2018 08:28:36 +0000
Message-ID: <34296.rc178747912@nixpkgs.nixlore.dev>
In-Reply-To: <34296.rc170121266@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.rc170121266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r178747912
X-GitHub-Login: dotlambda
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

If you leave out `name` in the misaka expression, there is no need to override any of `name` or `pname`.

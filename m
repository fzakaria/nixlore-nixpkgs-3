From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Thu, 22 Feb 2018 23:06:40 +0000
Message-ID: <34296.rc170122022@nixpkgs.nixlore.dev>
In-Reply-To: <34296.patch.6d09fbfcf4a7@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.patch.6d09fbfcf4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r170122022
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

Better specify `python` as an argument and override as in https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/default.nix.
This will make sure that all dependencies use the old version of misaka as well (which is of course not necessary right now but might be in the future).

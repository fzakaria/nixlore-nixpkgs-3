From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duktape: init at 2.2.0
Date: Fri, 26 Jan 2018 12:50:46 +0000
Message-ID: <34285.rc164103346@nixpkgs.nixlore.dev>
In-Reply-To: <34285.patch.fd7acb921800@nixpkgs.nixlore.dev>
References: <34285@nixpkgs.nixlore.dev> <34285.patch.fd7acb921800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34285#discussion_r164103346
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/duktape/default.nix b/pkgs/development/interpreters/duktape/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install -d $out/bin
> +    install -m755 duk $out/bin/
> +    install -d $out/lib
> +    install -m755 libduktape* $out/lib/
> +  '';
> +  enableParallelBuilding = true;
> +
> +  meta = {

Use `with stdenv.lib;`

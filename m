From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sogo: Init at 4.0.8
Date: Sun, 28 Jul 2019 22:29:07 +0000
Message-ID: <65530.rc308021226@nixpkgs.nixlore.dev>
In-Reply-To: <65530.patch.37af0817bf43@nixpkgs.nixlore.dev>
References: <65530@nixpkgs.nixlore.dev> <65530.patch.37af0817bf43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65530#discussion_r308021226
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sope/default.nix b/pkgs/development/libraries/sope/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # Yes, this is ugly.
> +  preFixup = ''
> +    cp -rlPa $out/nix/store/*/* $out
> +    rm -rf $out/nix/store
> +  '';
> +
> +  meta = {
> +    description = "SOPE is an extensive set of frameworks which form a complete Web application server environment";

Please do not start with the package name.

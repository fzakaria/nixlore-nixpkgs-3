From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Added the option to enable Gitlab Container Registry
Date: Tue, 07 Apr 2020 22:08:49 +0000
Message-ID: <77639.rc405142587@nixpkgs.nixlore.dev>
In-Reply-To: <77639.patch.45c2a9890bde@nixpkgs.nixlore.dev>
References: <77639@nixpkgs.nixlore.dev> <77639.patch.45c2a9890bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77639#discussion_r405142587
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
> @@ -32,6 +32,94 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : with lib; {
>          databasePasswordFile = pkgs.writeText "dbPassword" "xo0daiF4";
>          initialRootPasswordFile = pkgs.writeText "rootPassword" initialRootPassword;
>          smtp.enable = true;
> +        registry = {
> +          enable = true;
> +          certFile = pkgs.writeText "registry.crt" ''

can you create certs on the fly, like in `taskserver.nix`? This should be way more readable  than dumping ~80lines here ;-)

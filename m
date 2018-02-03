From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nixops-dns: init
Date: Sat, 03 Feb 2018 03:32:09 +0000
Message-ID: <34511.rc165803564@nixpkgs.nixlore.dev>
In-Reply-To: <34511.rc165631718@nixpkgs.nixlore.dev>
References: <34511@nixpkgs.nixlore.dev> <34511.rc165631718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34511#discussion_r165803564
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nixops-dns.nix b/nixos/modules/services/networking/nixops-dns.nix
> @@ -0,0 +1,67 @@
> [...]
> +with lib;
> +let
> +  pkg = pkgs.nixops-dns;
> +  cfg = config.services.nixops-dns;
> +in
> +
> +{
> +  options = {

I've tried to address this via user option (The user the nixops-dns daemon should run as.) which propagates to serviceConfig `User = cfg.user;` bellow. Not sure about the group tho.

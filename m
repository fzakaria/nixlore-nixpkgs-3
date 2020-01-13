From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/public-inbox: init
Date: Mon, 13 Jan 2020 12:35:55 +0000
Message-ID: <77450.rc365781017@nixpkgs.nixlore.dev>
In-Reply-To: <77450.rc365600786@nixpkgs.nixlore.dev>
References: <77450@nixpkgs.nixlore.dev> <77450.rc365600786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77450#discussion_r365781017
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,431 @@
> [...]
> +                    cfg.watch.spamCheck == "spamc";
> +
> +in
> +
> +{
> +  options = {
> +    services.public-inbox = {
> +      enable = mkEnableOption "the public-inbox mail archiver";

I have never seen a URL in a `mkEnableOption`, and just looked through 30 or so of them and didn’t see any there either. So I don’t think it makes sense to add one for this one module when we don’t do so elsewhere.

In Nixpkgs, package URLs go in the `meta` attribute for the package, and `pkgs.public-inbox.meta.homepage` is indeed set to the correct value.

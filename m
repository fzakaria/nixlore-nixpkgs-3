From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 08:23:43 +0000
Message-ID: <50891.rc447502655@nixpkgs.nixlore.dev>
In-Reply-To: <50891.rc447374509@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.rc447374509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447502655
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -1,55 +1,279 @@
> [...]
>    options = {
> -    services.tinydns = {
> -      enable = mkOption {
> -        default = false;
> -        type = types.bool;
> -        description = "Whether to run the tinydns dns server";
> -      };
> +    services.tinydns = mkOption {

Yes, I already wondered how this must be handled. Didn't find documentation regarding this point. Who is responsible for this changelog entry?

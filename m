From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/isync: init
Date: Fri, 09 Aug 2019 03:39:04 +0000
Message-ID: <58088.rc312319375@nixpkgs.nixlore.dev>
In-Reply-To: <58088.patch.4e25ace5b1a2@nixpkgs.nixlore.dev>
References: <58088@nixpkgs.nixlore.dev> <58088.patch.4e25ace5b1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58088#discussion_r312319375
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/isync.nix b/nixos/modules/services/mail/isync.nix
> @@ -0,0 +1,72 @@
> [...]
> +let
> +  cfg = config.services.isync;
> +in {
> +
> +  options.services.isync = {
> +    enable = mkEnableOption "Isync, a software to dispose your mailbox(es) as a local Maildir(s)";
> +
> +    install = mkOption {

I'm a bit confused as to why there's both `enable` and `install` doing pretty much the same

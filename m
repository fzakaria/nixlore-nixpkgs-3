From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 06 Aug 2019 01:30:11 +0000
Message-ID: <65397.rc310850643@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309767676@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309767676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r310850643
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +  ###### interface
> +  options.services.sympa = with types; {
> +
> +    enable = mkEnableOption "Sympa mailing list manager";
> +
> +    dataDir = mkOption {
> +      type = path;
> +      default = "/var/lib/sympa";

I've got no use case for configurable user/group, added it to the module because many other modules have it, not sure whether it's really useful though.

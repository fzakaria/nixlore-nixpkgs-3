From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Thu, 24 Jan 2019 06:16:33 +0000
Message-ID: <42838.rc250477750@nixpkgs.nixlore.dev>
In-Reply-To: <42838.rc250340027@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.rc250340027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r250477750
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -130,7 +135,30 @@ let
> [...]
> +      # used also in apache
> +      # { modules = [ { options = res.options; config = svc.config or svc; } ];
> +      #   check = false;
> +      # The result is a set of two attributes
> +      moduleStructuredConfig = (lib.evalModules {
> +        modules = [
> +          module
> +          { settings = commonStructuredConfig; }

I believe it should be hard to override as it contains the default nixos config from common-config.nix. This kind of consideration will make more sense when/if we expose a boot.kernel.structuredConfig I suppose.

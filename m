From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] add ability to merge structured configs
Date: Wed, 23 Jan 2019 19:28:29 +0000
Message-ID: <42838.rc250340027@nixpkgs.nixlore.dev>
In-Reply-To: <42838.patch.3bb7b3f02e88@nixpkgs.nixlore.dev>
References: <42838@nixpkgs.nixlore.dev> <42838.patch.3bb7b3f02e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42838#discussion_r250340027
X-GitHub-Login: infinisil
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

Wouldn't it make sense to wrap this in a `mkDefault`? Because you should be able to override all of these easily without having to use `mkForce`.

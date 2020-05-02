From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doas: init
Date: Sat, 02 May 2020 18:55:29 +0000
Message-ID: <86488.rc418994495@nixpkgs.nixlore.dev>
In-Reply-To: <86488.patch.446fb0097af6@nixpkgs.nixlore.dev>
References: <86488@nixpkgs.nixlore.dev> <86488.patch.446fb0097af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86488#discussion_r418994495
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -0,0 +1,265 @@
> [...]
> +
> +  ###### interface
> +
> +  options.security.doas = {
> +
> +    enable = mkOption {
> +      type = with types; bool;
> +      default = true;

We should default to `false`.

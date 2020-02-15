From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sat, 15 Feb 2020 15:46:26 +0000
Message-ID: <75800.rc379838955@nixpkgs.nixlore.dev>
In-Reply-To: <75800.rc379351709@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.rc379351709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r379838955
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -22,6 +147,17 @@ in {
>  
>      systemd.packages = [ pkgs.iwd ];
>  
> +    systemd.services.iwd.preStart = mkIf (cfg.networks != {}) (concatStrings (
> +      flip mapAttrsToList predefinedNetworks (file: content: ''
> +        ln -sf '${content.file}' "${encodeIfNeeded file content.extension}"

At least not yet, I'm using this change for several months and the preStart hook works fine. If the upstream systemd unit (we're currently using and modifying in the module) becomes more strict, we'd have to fix it accordingly IMHO.

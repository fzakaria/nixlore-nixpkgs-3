From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Fri, 14 Feb 2020 10:17:34 +0000
Message-ID: <75800.rc379351709@nixpkgs.nixlore.dev>
In-Reply-To: <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r379351709
X-GitHub-Login: dtzWill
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

Maybe dumb question, but does the preStart run outside of whatever systemd bits may be limiting iwd's filesystem accesses at runtime? I'm not sure which directives are enabled anyway, but curious as offhand I don't know if that's already locked down in preStart or not.  I suppose if it works at all then that means it's good :).

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: custom config key types
Date: Fri, 08 Jun 2018 06:21:19 +0000
Message-ID: <40686.rc193961855@nixpkgs.nixlore.dev>
In-Reply-To: <40686.rc193753005@nixpkgs.nixlore.dev>
References: <40686@nixpkgs.nixlore.dev> <40686.rc193753005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40686#discussion_r193961855
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -62,6 +62,66 @@ in
>          '';
>        };
>  
> +      pubkeyAcceptedKeyTypes = mkOption {
> +        type = types.listOf types.str;
> +        # Allow DSA keys for now. (These were deprecated in OpenSSH 7.0.)
> +        default = [

Changed to next variant

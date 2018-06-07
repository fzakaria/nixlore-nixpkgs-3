From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: custom config key types
Date: Thu, 07 Jun 2018 14:56:53 +0000
Message-ID: <40686.rc193778140@nixpkgs.nixlore.dev>
In-Reply-To: <40686.rc193753005@nixpkgs.nixlore.dev>
References: <40686@nixpkgs.nixlore.dev> <40686.rc193753005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40686#discussion_r193778140
X-GitHub-Login: dotlambda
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

To me it does. I don't see any advantage in having to list the default types if you just want to add some.

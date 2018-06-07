From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: custom config key types
Date: Thu, 07 Jun 2018 13:49:28 +0000
Message-ID: <40686.rc193753005@nixpkgs.nixlore.dev>
In-Reply-To: <40686.patch.05bc5fed2886@nixpkgs.nixlore.dev>
References: <40686@nixpkgs.nixlore.dev> <40686.patch.05bc5fed2886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40686#discussion_r193753005
X-GitHub-Login: grahamc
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

I think it may be better to not list all the types, but stay with the `+ssh-dss` instead. This way we get the default recommended options from the ssh package and don't have to remember to update this list when the recommendations change. Does that seem sensible?

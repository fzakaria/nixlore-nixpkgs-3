From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: add custom options
Date: Wed, 13 Jun 2018 14:58:15 +0000
Message-ID: <41792.rc195116759@nixpkgs.nixlore.dev>
In-Reply-To: <41792.patch.5b6120a2cd6a@nixpkgs.nixlore.dev>
References: <41792@nixpkgs.nixlore.dev> <41792.patch.5b6120a2cd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41792#discussion_r195116759
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -290,13 +290,71 @@ in
> [...]
> +          Specifies whether sshd should look up the remote host name, and to check that the resolved host name for
>            the remote IP address maps back to the very same IP address.
>            If this option is set to no (the default) then only addresses and not host names may be used in
>            ~/.ssh/authorized_keys from and sshd_config Match Host directives.
>          '';
>        };
>  
> +      useTCPKeepAlive = mkOption {

I think this is problematic from a maintenance point of view. I'd expect this to be auto-generated from some sources, which you don't seem to provide, which means that in two years it will be out of date and broken for someone.

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: add custom options
Date: Wed, 13 Jun 2018 19:02:57 +0000
Message-ID: <41792.rc195200857@nixpkgs.nixlore.dev>
In-Reply-To: <41792.rc195116759@nixpkgs.nixlore.dev>
References: <41792@nixpkgs.nixlore.dev> <41792.rc195116759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41792#discussion_r195200857
X-GitHub-Login: Izorkin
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

Me use official documentation - https://man.openbsd.org/sshd_config#TCPKeepAlive Renamed to tcpKeepAlive

From: "abrenk" <abrenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: use nftables backend if enabled
Date: Mon, 27 Jan 2020 09:45:48 +0000
Message-ID: <70078.rc371141586@nixpkgs.nixlore.dev>
In-Reply-To: <70078.rc370965891@nixpkgs.nixlore.dev>
References: <70078@nixpkgs.nixlore.dev> <70078.rc370965891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70078#discussion_r371141586
X-GitHub-Login: abrenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
> @@ -104,22 +107,24 @@ in {
> [...]
>        # The sshguard ipsets must exist before we invoke
>        # iptables. sshguard creates the ipsets after startup if
>        # necessary, but if we let sshguard do it, we can't reliably add
>        # the iptables rules because postStart races with the creation
>        # of the ipsets. So instead, we create both the ipsets and
>        # firewall rules before sshguard starts.
> -      preStart = ''
> +      preStart = optionalString config.networking.firewall.enable ''

It is related and required. `iptables` and `ipset` are not installed when `nftables` is used. The preStart script wouldn't work or make sense as it is not needed to prepare any ipsets or iptables rules.

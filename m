From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: use nftables backend if enabled
Date: Sun, 26 Jan 2020 00:46:46 +0000
Message-ID: <70078.rc370965891@nixpkgs.nixlore.dev>
In-Reply-To: <70078.patch.baf6113b76e8@nixpkgs.nixlore.dev>
References: <70078@nixpkgs.nixlore.dev> <70078.patch.baf6113b76e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70078#discussion_r370965891
X-GitHub-Login: Profpatsch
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

This change looks unrelated? Or is it required?

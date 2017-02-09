From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Thu, 09 Feb 2017 16:50:22 +0000
Message-ID: <22586.rc100352662@nixpkgs.nixlore.dev>
In-Reply-To: <22586.rc100325391@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.rc100325391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r100352662
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -128,6 +128,16 @@ in
> [...]
>  
> +      firewallOpenPorts = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = ''
> +          Specifies whether the ports the SSH daemon listens on must
> +          be enabled in the firewall. Remember to open at least some
> +          of them.

Could you be more specific as to why it might be useful to combine `services.openssh.listenAddresses` with this PR?
I must confess I don't really understand how to use `services.openssh.listenAddresses`: it sends RST packets (revealing that there's an SSH server running on the machine), and it is so easy to lock yourself out by just testing things, without any real way to go back.

In my situation (VPS + nixops), this PR would have enabled me to just logged via a "web console", and type "iptables -F" to re-enable everything, whereas `listenAddresses` forced me to write a new ssh configuration in the web console (with an incorrect keyboard layout and a terrible lag), and then to try and understand how to start an SSH server in the command line just be able to run nixops again.

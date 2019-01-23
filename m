From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: fix syslog identifiers and pid file
Date: Wed, 23 Jan 2019 20:32:28 +0000
Message-ID: <54495.rc250361104@nixpkgs.nixlore.dev>
In-Reply-To: <54495.patch.ee472e4521f8@nixpkgs.nixlore.dev>
References: <54495@nixpkgs.nixlore.dev> <54495.patch.ee472e4521f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54495#discussion_r250361104
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
> @@ -90,7 +90,7 @@ in {
>      environment.systemPackages = [ pkgs.sshguard pkgs.iptables pkgs.ipset ];
>  
>      environment.etc."sshguard.conf".text = let
> -        list_services = ( name:  "-t ${name} ");
> +        list_services = ( name:  "-t '${name}' ");

You can use `lib.escapeShellArg`

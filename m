From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: fix syslog identifiers and pid file
Date: Mon, 28 Jan 2019 09:36:34 +0000
Message-ID: <54495.rc251336702@nixpkgs.nixlore.dev>
In-Reply-To: <54495.patch.ee472e4521f8@nixpkgs.nixlore.dev>
References: <54495@nixpkgs.nixlore.dev> <54495.patch.ee472e4521f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54495#discussion_r251336702
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
> @@ -77,65 +78,65 @@ in {
> [...]
>    };
>  
> -
>    ###### implementation
>  
>    config = mkIf cfg.enable {
>  
> -    environment.systemPackages = [ pkgs.sshguard pkgs.iptables pkgs.ipset ];

Is `sshguard` useless on the command line? Is that the reason for the removal of this?

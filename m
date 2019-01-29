From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: fix syslog identifiers and pid file
Date: Tue, 29 Jan 2019 04:09:40 +0000
Message-ID: <54495.rc251686085@nixpkgs.nixlore.dev>
In-Reply-To: <54495.rc251336702@nixpkgs.nixlore.dev>
References: <54495@nixpkgs.nixlore.dev> <54495.rc251336702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54495#discussion_r251686085
X-GitHub-Login: peterhoeg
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

Correct, you don't interact with sshguard. You could argue that ```ipset``` should be there in case you want to manually inspect the ipset that sshguard manipulates but for all normal uses, neither of these are needed.

From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nslcd: restart when nslcd.conf changes and let pwdutils tools use libnss_ldap.so
Date: Tue, 18 Sep 2018 16:34:51 +0000
Message-ID: <46792.rc218505915@nixpkgs.nixlore.dev>
In-Reply-To: <46792.rc218321485@nixpkgs.nixlore.dev>
References: <46792@nixpkgs.nixlore.dev> <46792.rc218321485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46792#discussion_r218505915
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
> @@ -214,6 +214,9 @@ in
>        if cfg.daemon.enable then nss_pam_ldapd else nss_ldap
>      );
>  
> +    # Let pwdutils tools query nslcd through lbnss_ldap.so.
> +    environment.sessionVariables.LD_LIBRARY_PATH = [ "${pkgs.nss_pam_ldapd}/lib" ];

oh right, thank you Mic92! I've amended the pull request (as suggested by https://nixos.org/nixpkgs/manual/#idm140737315696608 )
The result seems ok.
```
# echo $LD_LIBRARY_PATH
/nix/store/rx76y57vl69ynnig325pid8jb0466298-systemd-239/lib:/nix/store/lm4vib2nl74z5hpsn11wfw2jxvmsgrwb-nss-pam-ldapd-0.9.7/lib
```
I still don't know though how to let `passwd` actually change a password through LDAP.

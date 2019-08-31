From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auditd service: make more useful
Date: Sat, 31 Aug 2019 16:03:31 +0000
Message-ID: <62954.rc319728701@nixpkgs.nixlore.dev>
In-Reply-To: <62954.rc305578057@nixpkgs.nixlore.dev>
References: <62954@nixpkgs.nixlore.dev> <62954.rc305578057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62954#discussion_r319728701
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -6,6 +6,10 @@ with lib;
>    options.security.auditd.enable = mkEnableOption "the Linux Audit daemon";
>  
>    config = mkIf config.security.auditd.enable {
> +    boot.kernelParams = [ "audit=1" ];
> +
> +    environment.systemPackages = [ pkgs.audit ];

You raises a good point in that there is no general consensus when it is acceptable to add a package to `environment.systemPackages` in a module. It would be nice to have some guidelines in the NixOS manual, after a decision has been adequately discussed and agreed upon. As you mention, though, this may not be the time and PR to draw the line in the sand... :smile:

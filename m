From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auditd service: make more useful
Date: Sun, 18 Aug 2019 18:47:49 +0000
Message-ID: <62954.rc314997561@nixpkgs.nixlore.dev>
In-Reply-To: <62954.rc305578057@nixpkgs.nixlore.dev>
References: <62954@nixpkgs.nixlore.dev> <62954.rc305578057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62954#discussion_r314997561
X-GitHub-Login: abbradar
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

I see, but isn't one opts in when they enable `auditd` module? Otherwise it's difficult to decide when we should stop with pre-setting options (for example - should we set `audit=1` here?). My usual rule-of-thumb is "if the daemon needs to be controlled by a user we should install the package".

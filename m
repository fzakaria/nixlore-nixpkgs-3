From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auditd service: make more useful
Date: Sat, 31 Aug 2019 15:57:57 +0000
Message-ID: <62954.rc319728531@nixpkgs.nixlore.dev>
In-Reply-To: <62954.rc305578057@nixpkgs.nixlore.dev>
References: <62954@nixpkgs.nixlore.dev> <62954.rc305578057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62954#discussion_r319728531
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

@FRidh does that sound reasonable to you?

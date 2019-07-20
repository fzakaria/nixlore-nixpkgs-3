From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auditd service: make more useful
Date: Sat, 20 Jul 2019 12:18:04 +0000
Message-ID: <62954.rc305578057@nixpkgs.nixlore.dev>
In-Reply-To: <62954.patch.c3865335fbdf@nixpkgs.nixlore.dev>
References: <62954@nixpkgs.nixlore.dev> <62954.patch.c3865335fbdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62954#discussion_r305578057
X-GitHub-Login: FRidh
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

I'm of the opinion we should avoid installing packages because it is not possible to opt-out of it.

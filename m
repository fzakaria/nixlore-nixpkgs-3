From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/usbguard: ensure the audit log file can be created
Date: Fri, 31 Aug 2018 09:34:46 +0000
Message-ID: <45811.rc214296824@nixpkgs.nixlore.dev>
In-Reply-To: <45811.patch.9b9ba8405bc9@nixpkgs.nixlore.dev>
References: <45811@nixpkgs.nixlore.dev> <45811.patch.9b9ba8405bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45811#discussion_r214296824
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
> @@ -188,11 +188,14 @@ in {
> [...]
> +      preStart = ''
> +        mkdir -p $(dirname "${cfg.ruleFile}") $(dirname "${cfg.auditFilePath}") "${cfg.IPCAccessControlFiles}" \
> +          && ([ -f "${cfg.ruleFile}" ] || touch ${cfg.ruleFile})
> +      '';
>  
>        serviceConfig = {
>          Type = "simple";
> -        ExecStart = ''${pkgs.usbguard}/bin/usbguard-daemon -P -d -k -c ${daemonConfFile}'';

What's this change?

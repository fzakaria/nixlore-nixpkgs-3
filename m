From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mutable users vs authorizedKeysFiles
Date: Mon, 25 Jun 2018 08:15:38 +0000
Message-ID: <42526.rc197712147@nixpkgs.nixlore.dev>
In-Reply-To: <42526.patch.92131c62c9a4@nixpkgs.nixlore.dev>
References: <42526@nixpkgs.nixlore.dev> <42526.patch.92131c62c9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42526#discussion_r197712147
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -287,7 +287,7 @@ let
>            ${optionalString cfg.logFailures
>                "auth required pam_tally.so"}
>            ${optionalString (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth)
> -              "auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=~/.ssh/authorized_keys:~/.ssh/authorized_keys2:/etc/ssh/authorized_keys.d/%u"}
> +              "auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=${concatStringsSet ":" config.services.openssh.authorizedKeysFiles}"}

`concatStringsSet` -> `concatStringsSep`

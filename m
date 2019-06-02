From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mutable users vs authorizedKeysFiles
Date: Sun, 02 Jun 2019 17:12:28 +0000
Message-ID: <42526.rc289650442@nixpkgs.nixlore.dev>
In-Reply-To: <42526.patch.92131c62c9a4@nixpkgs.nixlore.dev>
References: <42526@nixpkgs.nixlore.dev> <42526.patch.92131c62c9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42526#discussion_r289650442
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -287,7 +287,7 @@ let
>            ${optionalString cfg.logFailures
>                "auth required pam_tally.so"}
>            ${optionalString (config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth)
> -              "auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=~/.ssh/authorized_keys:~/.ssh/authorized_keys2:/etc/ssh/authorized_keys.d/%u"}
> +              "auth sufficient ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so file=${concatStringsSep ":" config.services.openssh.authorizedKeysFiles}"}

This change will be obsolete by #62317.

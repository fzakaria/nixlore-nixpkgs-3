From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duosec: replace insecure skey option with secure secretKeyFile option
Date: Fri, 31 Jan 2020 20:46:56 +0000
Message-ID: <78938.rc373678197@nixpkgs.nixlore.dev>
In-Reply-To: <78938.rc373676356@nixpkgs.nixlore.dev>
References: <78938@nixpkgs.nixlore.dev> <78938.rc373676356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78938#discussion_r373678197
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/duosec.nix b/nixos/modules/security/duosec.nix
> @@ -195,21 +184,49 @@ in
> [...]
> +
> +    security.wrappers.login_duo.source = "${pkgs.duo-unix.out}/bin/login_duo";
> +
> +    system.activationScripts = {
> +      login_duo = mkIf cfg.ssh.enable ''
> +        mkdir -m 0755 -p /etc/duo
> +
> +        umask 277

Specifically for this PR if a sysadmin has `ssh.enable = true; pam.enable = false;` and deploys, followed by `ssh.enable = false; pam.enable = true;` this will result in files lingering under `/etc/duo` and produce the unintended result.

As a bare minimum the script should be cleaning up files which aren't meant to be there on every deploy. I just want to know to what degree I should go to, and what the expectation is.

Thanks for feedback @grahamc!

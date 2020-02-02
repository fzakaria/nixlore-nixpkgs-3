From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duosec: replace insecure skey option with secure secretKeyFile option
Date: Sun, 02 Feb 2020 00:59:52 +0000
Message-ID: <78938.rc373811489@nixpkgs.nixlore.dev>
In-Reply-To: <78938.rc373674906@nixpkgs.nixlore.dev>
References: <78938@nixpkgs.nixlore.dev> <78938.rc373674906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78938#discussion_r373811489
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/duosec.nix b/nixos/modules/security/duosec.nix
> @@ -195,21 +184,49 @@ in
> [...]
> -       ''}
> -     '');
> +    environment.systemPackages = [ pkgs.duo-unix ];
> +
> +    security.wrappers.login_duo.source = "${pkgs.duo-unix.out}/bin/login_duo";
> +
> +    system.activationScripts = {
> +      login_duo = mkIf cfg.ssh.enable ''

Hmm hard to say, for one I think cleaning up when it's disabled again is needed, but on the other hand having such code run for all disabled modules (which increases in number over time) is kind of unnecessary. Since this handles a secret key I think having it be cleaned up is more important here.

Ideally we might have a `system.deactivationScripts` which are scripts run when a system is deactivated again.

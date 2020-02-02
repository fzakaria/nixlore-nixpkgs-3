From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duosec: replace insecure skey option with secure secretKeyFile option
Date: Sun, 02 Feb 2020 14:26:54 +0000
Message-ID: <78938.rc373850098@nixpkgs.nixlore.dev>
In-Reply-To: <78938.rc373674906@nixpkgs.nixlore.dev>
References: <78938@nixpkgs.nixlore.dev> <78938.rc373674906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78938#discussion_r373850098
X-GitHub-Login: aanderse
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

@Infinisil `deactivationScripts`: yeah that might be a good idea. What do you think about new variant I pushed for now?

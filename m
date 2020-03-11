From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duosec: replace insecure skey option with secure secretKeyFile option
Date: Wed, 11 Mar 2020 02:37:33 +0000
Message-ID: <78938.rc390716195@nixpkgs.nixlore.dev>
In-Reply-To: <78938.rc373674906@nixpkgs.nixlore.dev>
References: <78938@nixpkgs.nixlore.dev> <78938.rc373674906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78938#discussion_r390716195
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

@Infinisil ping because secrets stored in `/etc` with strict permissions are better than secrets stored in `/nix/store`.

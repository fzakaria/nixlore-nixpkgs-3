From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duosec: replace insecure skey option with secure secretKeyFile option
Date: Fri, 31 Jan 2020 20:37:50 +0000
Message-ID: <78938.rc373674906@nixpkgs.nixlore.dev>
In-Reply-To: <78938.patch.6f0c1cdbd9ff@nixpkgs.nixlore.dev>
References: <78938@nixpkgs.nixlore.dev> <78938.patch.6f0c1cdbd9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78938#discussion_r373674906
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

What is the expectation of cleanup when using `activationScripts`? ping @Infinisil for opinions.

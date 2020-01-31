From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duosec: replace insecure skey option with secure secretKeyFile option
Date: Fri, 31 Jan 2020 20:41:53 +0000
Message-ID: <78938.rc373676356@nixpkgs.nixlore.dev>
In-Reply-To: <78938.patch.6f0c1cdbd9ff@nixpkgs.nixlore.dev>
References: <78938@nixpkgs.nixlore.dev> <78938.patch.6f0c1cdbd9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78938#discussion_r373676356
X-GitHub-Login: grahamc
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

I'm not sure how isolated activation scripts are.  Something to look in to and maybe not necessary, but my first thought was "oh, mayb ethat should be wrapped in a subshell with `(...this code ...)` to prevent umask changes spreading." But now that I type it out, I feel pretty sure the isolation is fine... :)

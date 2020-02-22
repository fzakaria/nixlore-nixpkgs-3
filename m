From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duosec: replace insecure skey option with secure secretKeyFile option
Date: Sat, 22 Feb 2020 02:31:05 +0000
Message-ID: <78938.rc382878423@nixpkgs.nixlore.dev>
In-Reply-To: <78938.rc373674906@nixpkgs.nixlore.dev>
References: <78938@nixpkgs.nixlore.dev> <78938.rc373674906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78938#discussion_r382878423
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

@Infinisil reviewing some other modules I'm finding precedent for not cleaning up secrets "tweaked" by `activationScripts`: https://github.com/NixOS/nixpkgs/blob/c2c5dcc00b05f0f6007d7a997dc9d90aefb49f28/nixos/modules/config/ldap.nix#L229

I've gone back to the original way I was doing this as I think that is the most straight forward way. This is the same approach used in the `ldap` module. If you don't see this as a problem - or at least less of a problem than storing secrets in the nix store - I think we should accept the approach I've gone with here.

For context, citing https://duo.com/docs/duounix:
> Treat your secret key like a password
>
> The security of your Duo application is tied to the security of your secret key (skey). Secure it as you would any sensitive credential. Don't share it with unauthorized individuals or email it to anyone under any circumstances!

**Let me know what you think and if you accept I will run some final tests before a merge.**

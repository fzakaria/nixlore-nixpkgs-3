From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duosec: replace insecure skey option with secure secretKeyFile option
Date: Sun, 02 Feb 2020 15:44:48 +0000
Message-ID: <78938.rc373855349@nixpkgs.nixlore.dev>
In-Reply-To: <78938.patch.6f0c1cdbd9ff@nixpkgs.nixlore.dev>
References: <78938@nixpkgs.nixlore.dev> <78938.patch.6f0c1cdbd9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78938#discussion_r373855349
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/duosec.nix b/nixos/modules/security/duosec.nix
> @@ -194,22 +183,59 @@ in
> [...]
> +            cat ${pkgs.writeText "login_duo.conf" configFileLogin}
> +            printf 'skey = %s\n' "$(cat ${cfg.secretKeyFile})"
> +          } >"$conf"
> +
> +          chown sshd "$conf"
> +          mv -fT "$conf" /etc/duo/login_duo.conf
> +        '' else ''
> +          rm -f /etc/duo/login_duo.conf

Hmm that has me slightly worried now, because what if there are people who didn't use the NixOS module to manage this file

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duosec: replace insecure skey option with secure secretKeyFile option
Date: Sun, 02 Feb 2020 15:55:53 +0000
Message-ID: <78938.rc373856093@nixpkgs.nixlore.dev>
In-Reply-To: <78938.rc373855349@nixpkgs.nixlore.dev>
References: <78938@nixpkgs.nixlore.dev> <78938.rc373855349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78938#discussion_r373856093
X-GitHub-Login: aanderse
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

Yes something I considered but I'm not sure how to get around that if using `/etc/duo`.

Another potential alternative is to store the file elsewhere. From upstream documentation it *looks* like the config file location can be specified. I'm not sure where a great spot would be though. In the case of `login_duo.conf` this is only used by `ssh.service` so I could piggyback off the `ssh.service` and add `RuntimeDirectory = duo;` then a `preStart` script. It starts to feel a bit imposing on the `ssh` module, but probably worth it in this case.

I can't stress enough how bad it is that `skey` is in the nix store. This **has** to be fixed, so pick the solution that causes the least turbulence?

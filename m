From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add generatePrivateKeyFile option + test
Date: Fri, 30 Apr 2021 15:32:27 +0000
Message-ID: <60138.rc623971755@nixpkgs.nixlore.dev>
In-Reply-To: <60138.patch.06c83a14e182@nixpkgs.nixlore.dev>
References: <60138@nixpkgs.nixlore.dev> <60138.patch.06c83a14e182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60138#discussion_r623971755
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -182,9 +191,48 @@ let
> [...]
> +          RemainAfterExit = true;
> +        };
> +
> +        script = ''
> +          mkdir --mode 0644 -p "${dirOf values.privateKeyFile}"
> +          if [ ! -f "${values.privateKeyFile}" ]; then
> +            touch "${values.privateKeyFile}"
> +            chmod 0600 "${values.privateKeyFile}"

This is not safe.

The private key can be read by an unprivileged user who opens the file between `touch` and `chmod`.

`touch + chmod 600 + write` are never safe. This is why `install --mode` (like `mkdir --mode`) and `umask` exist. See for example the key generation section in [ArchWiki](https://wiki.archlinux.org/index.php/WireGuard#Key_generation) or [NixOS's wiki](https://nixos.wiki/wiki/Wireguard#Generate_keypair).

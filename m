From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add generatePrivateKeyFile option + test
Date: Fri, 30 Apr 2021 15:39:01 +0000
Message-ID: <60138.rc623976067@nixpkgs.nixlore.dev>
In-Reply-To: <60138.rc623971755@nixpkgs.nixlore.dev>
References: <60138@nixpkgs.nixlore.dev> <60138.rc623971755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60138#discussion_r623976067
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

Filed as #121288.

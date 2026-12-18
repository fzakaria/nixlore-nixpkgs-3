From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastrpc: init at 1.0.10
Date: Fri, 18 Dec 2026 17:18:06 +0000
Message-ID: <595228.rc4980811329@nixpkgs.nixlore.dev>
In-Reply-To: <595228.patch.9464774f614a@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev> <595228.patch.9464774f614a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#discussion_r4980811329
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218171806.7izF902Trohv8ApO3yqyoEIskS3brnTiQlD5EUbDnNA@z>

> diff --git a/nixos/modules/services/hardware/fastrpc.nix b/nixos/modules/services/hardware/fastrpc.nix
> @@ -0,0 +1,224 @@
> [...]
> +      ${cfg.package}/lib/udev/rules.d/60-fastrpc.rules > "$rules"
> +    if grep -F SYSTEMD_WANTS "$rules"; then
> +      echo "Unexpected FastRPC listener activation rule" >&2
> +      exit 1
> +    fi
> +  '';
> +
> +  yamlFor = model: ''

there are several options present, for example, CDSP_ARCH (which we need to set to v81 for glymur for example)

ADSP_ARCH
CDSP_ARCH
MDSP_ARCH
SDSP_ARCH

e.g. per-domain setting - we should also support this

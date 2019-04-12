From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tox-node: init
Date: Fri, 12 Apr 2019 19:23:29 +0000
Message-ID: <59368.rc275034583@nixpkgs.nixlore.dev>
In-Reply-To: <59368.patch.454aa43213a8@nixpkgs.nixlore.dev>
References: <59368@nixpkgs.nixlore.dev> <59368.patch.454aa43213a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59368#discussion_r275034583
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tox-node.nix b/nixos/modules/services/networking/tox-node.nix
> @@ -0,0 +1,152 @@
> [...]
> +        ExecStart = "${pkg}/bin/tox-node config ${configFile}";
> +        User = "tox-node";
> +        Restart = "always";
> +        PermissionsStartOnly = true;
> +      };
> +
> +      preStart = ''
> +        mkdir -m 700 -p ${homeDir}

On my end, `mkdir` will not update the mask if the dir already exists. Consider using `install` or explicitly `chmod` it.

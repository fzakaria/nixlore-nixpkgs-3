From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Wed, 30 Dec 2020 18:33:13 +0000
Message-ID: <86943.rc550287926@nixpkgs.nixlore.dev>
In-Reply-To: <86943.patch.3e204f058955@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev> <86943.patch.3e204f058955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#discussion_r550287926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscordctl/default.nix b/pkgs/tools/misc/betterdiscordctl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    })
> +  ];
> +
> +  preBuild = "sed -i 's/^nix=$/&yes/g;s/^DISABLE_UPGRADE=$/&yes/g' ./betterdiscordctl";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/doc/betterdiscordctl

```suggestion
    mkdir -p $out/bin $out/share/doc/betterdiscordctl
```

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Mon, 08 Jun 2020 10:22:35 +0000
Message-ID: <88577.rc436596381@nixpkgs.nixlore.dev>
In-Reply-To: <88577.patch.1db748ef6aa4@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.patch.1db748ef6aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436596381
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -0,0 +1,104 @@
> [...]
> +      sway-unwrapped.meta.maintainers
> +      evils
> +    ];
> +  };
> +};
> +
> +
> +inactive-windows-transparency = python3Packages.buildPythonPackage rec {

This avoids propagating dependencies:

```suggestion
inactive-windows-transparency = python3Packages.buildPythonApplication rec {
```

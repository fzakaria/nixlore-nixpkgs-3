From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dusk: init at 0-unstable-2026-04-29
Date: Mon, 14 Dec 2026 11:10:30 +0000
Message-ID: <558209.rc4912059788@nixpkgs.nixlore.dev>
In-Reply-To: <558209.patch.98300a8c93a1@nixpkgs.nixlore.dev>
References: <558209@nixpkgs.nixlore.dev> <558209.patch.98300a8c93a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558209#discussion_r4912059788
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dusk/package.nix b/pkgs/by-name/du/dusk/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +      --replace-fail /usr/share/xsessions "$out/share/xsessions"
> +  '';
> +
> +  preBuild = ''
> +    makeFlagsArray+=(
> +      "PREFIX=$out"
> +    )
> +  '';

```suggestion
  '';
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;
```

If applicable.

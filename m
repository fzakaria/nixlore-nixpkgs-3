From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Mon, 04 Jan 2021 01:14:04 +0000
Message-ID: <85827.rc551080784@nixpkgs.nixlore.dev>
In-Reply-To: <85827.patch.acdd2ce33ae9@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.patch.acdd2ce33ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r551080784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
> @@ -0,0 +1,77 @@
> [...]
> +    for file in resholve; do
> +      substituteInPlace $file --subst-var-by version ${version}
> +    done
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install resholve $out/bin/

```suggestion
    install -Dm755 resholve $out/bin/
```

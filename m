From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex-dlls: init at 2612
Date: Tue, 08 Dec 2026 14:45:38 +0000
Message-ID: <596488.rc4842519440@nixpkgs.nixlore.dev>
In-Reply-To: <596488.patch.fe7e1ab293bb@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.patch.fe7e1ab293bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r4842519440
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208144538.wFnjWJBasGfG1cn1_UEiEg84uV4klSjI054dA5qfIQ4@z>

> diff --git a/pkgs/by-name/fe/fex-dlls/package.nix b/pkgs/by-name/fe/fex-dlls/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +      extraArgs = [
> +        "--version-regex"
> +        "^FEX-(\\d+(?:\\.\\d+)?)$"
> +      ];
> +    };
> +
> +    meta = meta // {
> +      platforms = [ "aarch64-darwin" ];

```suggestion
      platforms = [
        "aarch64-darwin"
        "aarch64-linux"
      ];
```

I assume we also want to support aarch64-linux? Does it require any other patches, or is the same build effectively good for both? I confirmed it built, but my builder is a VM. I’m not able to test with games.

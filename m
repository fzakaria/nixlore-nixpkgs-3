From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.litex, python3Packages.litedram: init at 2026.08
Date: Fri, 01 Jan 2027 17:41:49 +0000
Message-ID: <590718.rc5117994455@nixpkgs.nixlore.dev>
In-Reply-To: <590718.patch.d4dfd55df4ca@nixpkgs.nixlore.dev>
References: <590718@nixpkgs.nixlore.dev> <590718.patch.d4dfd55df4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590718#discussion_r5117994455
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litex/default.nix b/pkgs/development/python-modules/litex/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-Z2QK3EvzZ/EypPzrOwhshInDXnDzG329p3+umkZpNX0=";
> +  };
> +
> +  # The darwin sandbox shares /tmp between build users.
> +  postPatch = ''
> +    substituteInPlace test/build/test_gowin_toolchain.py \
> +      --replace-fail '"/tmp/test_apicula_gw5"' 'os.path.join(tempfile.gettempdir(), "test_apicula_gw5")'

```suggestion
    substituteInPlace test/build/test_gowin_toolchain.py \
      --replace-fail \
        '"/tmp/test_apicula_gw5"' \
        'os.path.join(tempfile.gettempdir(), "test_apicula_gw5")'
```

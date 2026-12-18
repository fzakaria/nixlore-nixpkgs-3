From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mistral-vibe: 3.2.2 -> 3.2.3
Date: Fri, 18 Dec 2026 12:49:51 +0000
Message-ID: <602610.rc4977586726@nixpkgs.nixlore.dev>
In-Reply-To: <602610.patch.7c809f16e906@nixpkgs.nixlore.dev>
References: <602610@nixpkgs.nixlore.dev> <602610.patch.7c809f16e906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602610#discussion_r4977586726
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218124951.YwOhwZWvbSDZ2v3KokV3J8LGMS6cJ_GjAFA0-reWsSc@z>

> diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
> @@ -15,29 +15,34 @@
> [...]
> -    '';
> +    substituteInPlace tests/e2e/common.py \
> +      --replace-fail \
> +        'Path(sys.executable).with_name(' \
> +        "Path('$out/bin/vibe').with_name("
> +
> +    # The MCP client sanitizes the server environment, dropping the Nix test dependencies.
> +    substituteInPlace tests/tools/test_mcp.py \

```suggestion
        "Path('$out/bin/vibe').with_name("
    ''
    # The MCP client sanitizes the server environment, dropping the Nix test dependencies.
    + ''
    substituteInPlace tests/tools/test_mcp.py \
```

From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yanone-kaffeesatz: build from source, use installFonts
Date: Wed, 09 Dec 2026 00:19:37 +0000
Message-ID: <531833.rc4849763819@nixpkgs.nixlore.dev>
In-Reply-To: <531833.patch.4f3009c5e489@nixpkgs.nixlore.dev>
References: <531833@nixpkgs.nixlore.dev> <531833.patch.4f3009c5e489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531833#discussion_r4849763819
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209001937.uY_c3BDsaoVU9iQKssRaTLwwjClHGAHcNOU5JxyaDCE@z>

> diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
> @@ -1,32 +1,73 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-fail "venv: venv/touchfile" "" \
> +      --replace-fail "build.stamp: venv" "build.stamp:" \
> +      --replace-fail "test: venv build.stamp" "test: build.stamp" \
> +      --replace-fail "proof: venv build.stamp" "proof: build.stamp" \
> +      --replace-fail ". venv/bin/activate; " ""
> +  '';

```suggestion
  env.PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
```

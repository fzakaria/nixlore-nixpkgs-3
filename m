From: "vessd" <vessd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimi-code: init at 2.4.0
Date: Mon, 16 Nov 2026 10:20:30 +0000
Message-ID: <556629.rc4584493606@nixpkgs.nixlore.dev>
In-Reply-To: <556629.patch.4f1f9ae7a8c3@nixpkgs.nixlore.dev>
References: <556629@nixpkgs.nixlore.dev> <556629.patch.4f1f9ae7a8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556629#discussion_r4584493606
X-GitHub-Login: vessd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116102030.MWGyoVdjtTWxlO3O8zcdgPqbyZeecuHvv626hUV56as@z>

> diff --git a/pkgs/by-name/ki/kimi-code/package.nix b/pkgs/by-name/ki/kimi-code/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    mkdir --parents "$out/lib/kimi-code"
> +    cp --recursive \
> +      apps/kimi-code/{dist*,package.json} "$TMPDIR/kimi-code/node_modules" \
> +      "$out/lib/kimi-code"
> +    makeWrapper ${lib.getExe nodejs-slim} \
> +      "$out/bin/${finalAttrs.meta.mainProgram}" \
> +      --add-flags "$out/lib/kimi-code/dist/main.mjs" \
> +      --suffix PATH : ${

```suggestion
      --prefix PATH : ${
```
Matches convention, every comparable agent CLI (claude-code, cline, amp-cli, chatgpt) uses --prefix.

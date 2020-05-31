From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Sun, 31 May 2020 04:29:25 +0000
Message-ID: <87258.rc432908569@nixpkgs.nixlore.dev>
In-Reply-To: <87258.patch.a937391fac7e@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev> <87258.patch.a937391fac7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#discussion_r432908569
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +    makeWrapper "${nodejs}/bin/node" "$out/bin/code-server" \
> +      --add-flags "$out/libexec/code-server/out/node/entry.js"
> +  '';
> +
> +  passthru = {
> +    prefetchYarnCache = overrideDerivation yarnCache (d: {
> +      outputHash = "0000000000000000000000000000000000000000000000000000000000000000";

BTW `stdenv.lib.fakeSha256` exists with this same value, if you want to avoid embedding a long string of zeroes and maybe make it more semantically meaningful.

```suggestion
      outputHash = stdenv.lib.fakeSha256;
```

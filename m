From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Sat, 14 Oct 2017 07:24:21 +0000
Message-ID: <30399.rc144688532@nixpkgs.nixlore.dev>
In-Reply-To: <30399.patch.3a53c2fd1e5a@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev> <30399.patch.3a53c2fd1e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#discussion_r144688532
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/bootstrap.xml b/doc/bootstrap.xml
> @@ -0,0 +1,128 @@
> [...]
> +    name = "nixpkgs-bootstrap-stage1";
> +    builder = builtin-paths.shell;
> +    args = [
> +      (builtins.toFile "nixpkgs-unpacker" ''
> +        "$coreutils/mkdir" -p "$out"
> +        cd "$out"
> +        "$gzip" -c -d "$tarball" > temporary.tar
> +        "$tar" -xf temporary.tar --strip-components=1

instead of doing this in two steps, we can combine it into one (n.b.: this code should be tested):
```bash
"$gzip" -d < "$tarball" | "$tar" -x --strip-components=1
```
this idea courtesy of @cleverca22's similar bootstrapping expression for [IOHK](https://github.com/input-output-hk/iohk-ops/blob/staging/fetch-nixpkgs.nix#L13)

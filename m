From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sat, 27 Apr 2019 08:36:34 +0000
Message-ID: <59999.rc279148287@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.29fedf210f6e@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.29fedf210f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r279148287
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/java/canonicalize-jar.sh b/pkgs/build-support/java/canonicalize-jar.sh
> @@ -0,0 +1,28 @@
> +# Canonicalize the manifest & repack with deterministic timestamps.
> +canonicalizeJar() {
> +    local input="$(realpath -sm -- "$1")"
> +    local outer="$(pwd)"

This should be
```bash
local input outer
input="$(realpath -sm -- "$1")"
outer="$(pwd)"
```
See [ShellCheck warning SC2155](https://github.com/koalaman/shellcheck/wiki/SC2155).

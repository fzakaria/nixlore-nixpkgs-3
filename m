From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 10 Sep 2019 02:08:32 +0000
Message-ID: <68020.rc322525357@nixpkgs.nixlore.dev>
In-Reply-To: <68020.patch.a154cf6c3217@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.patch.a154cf6c3217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r322525357
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
> @@ -27,15 +27,31 @@ let
> [...]
> +    scratch=$(mktemp -d -t tmp.XXXXXXXXXX)
> +    function finish {
> +      rm -rf "$scratch"
> +    }
> +    trap finish EXIT
> +
> +    input="${root-file-name}"
> +    output="$1"

Can we get a proper error message?

```
/nix/store/5aaawjbykizafk1hqw2hkip6a1668n9i-docs-build/bin/docs-build: line 13: $1: unbound variable
```

Or default to `out` like before.

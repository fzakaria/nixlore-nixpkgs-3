From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sun, 06 Jun 2021 00:10:29 +0000
Message-ID: <59999.rc646051569@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.29fedf210f6e@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.29fedf210f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r646051569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/canonicalize-jars.sh b/pkgs/build-support/setup-hooks/canonicalize-jars.sh
> @@ -0,0 +1,17 @@
> [...]
> +  dir="$(realpath -sm -- "$dir")"
> +  while IFS= read -rd '' f; do
> +    canonicalizeJar "$f"
> +  done < <(find -- "$dir" -type f -name '*.jar' -print0)
> +  stopNest
> +}
> +
> +. @canonicalize_jar@

```suggestion
source @canonicalize_jar@
```

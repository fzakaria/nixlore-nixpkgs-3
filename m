From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sun, 06 Jun 2021 00:11:07 +0000
Message-ID: <59999.rc646051624@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.29fedf210f6e@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.29fedf210f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r646051624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/java/canonicalize-jar.sh b/pkgs/build-support/java/canonicalize-jar.sh
> @@ -0,0 +1,30 @@
> [...]
> +
> +# See also the Java specification's JAR requirements:
> +# https://docs.oracle.com/javase/8/docs/technotes/guides/jar/jar.html#Notes_on_Manifest_and_Signature_Files
> +canonicalizeJarManifest() {
> +    local input=''
> +    input="$(realpath -sm -- "$1")"
> +    (head -n 1 "$input" && tail -n +2 "$input" | sort | grep -v '^\s*$') > \
> +      "$input-tmp"

```suggestion
    (head -n 1 "$input" && tail -n +2 "$input" | sort | grep -v '^\s*$') > "$input-tmp"
```

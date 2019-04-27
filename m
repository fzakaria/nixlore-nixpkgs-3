From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sat, 27 Apr 2019 08:37:22 +0000
Message-ID: <59999.rc279148304@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.29fedf210f6e@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.29fedf210f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r279148304
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/java/canonicalize-jar.sh b/pkgs/build-support/java/canonicalize-jar.sh
> @@ -0,0 +1,28 @@
> [...]
> +    rm -rf "$input-tmp"
> +    mv "$outer/tmp-out.jar" "$input"
> +}
> +
> +# See also the Java specification's JAR requirements:
> +# https://docs.oracle.com/javase/8/docs/technotes/guides/jar/jar.html#Notes_on_Manifest_and_Signature_Files
> +canonicalizeJarManifest() {
> +    local input="$(realpath -sm -- "$1")"

SC2155:
```sh
local input
input="$(realpath -sm -- "$1")"
```

From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make symlinks that refer to the same output relative
Date: Tue, 26 Nov 2019 12:55:36 +0000
Message-ID: <74253.rc350723856@nixpkgs.nixlore.dev>
In-Reply-To: <74253.patch.437b024bc1a1@nixpkgs.nixlore.dev>
References: <74253@nixpkgs.nixlore.dev> <74253.patch.437b024bc1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74253#discussion_r350723856
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-symlinks-relative.sh b/pkgs/build-support/setup-hooks/make-symlinks-relative.sh
> @@ -0,0 +1,23 @@
> [...]
> +# ensure that the symlink is relative. This removes references to the output
> +# has from the resulting store paths and thus the NAR files.
> +_makeSymlinksRelative() {
> +    local symlinkTarget
> +    local relativeTarget
> +    while IFS= read -r -d $'\0' f; do
> +        symlinkTarget=$(readlink "$f")
> +        if [ "${symlinkTarget:0:${#prefix}}" != "$prefix" ]; then

This check has the potential to produce false negatives when two outputs share the same prefix:
```
/nix/store
├── 1111-out
│  └── file -> /nix/store/1111-out2/1234
└── 1111-out2
   └── 1234
```
In this case `/nix/store/1111-out/file` would be rewritten to `file -> 1234`.

```suggestion
        if [[ "$symlinkTarget"/ != "$prefix"/* ]]; then
```

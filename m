From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Avoid subshells
Date: Fri, 20 Sep 2019 04:08:18 +0000
Message-ID: <69131.rc326464584@nixpkgs.nixlore.dev>
In-Reply-To: <69131.patch.42482a1d60c5@nixpkgs.nixlore.dev>
References: <69131@nixpkgs.nixlore.dev> <69131.patch.42482a1d60c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69131#discussion_r326464584
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -449,7 +449,8 @@ findInputs() {
>              [[ -f "$pkg/nix-support/$file" ]] || continue
> 
>              local pkgNext
> -            for pkgNext in $(< "$pkg/nix-support/$file"); do
> +            read -r -d '' pkgNext < "$pkg/nix-support/$file" || true
> +            for pkgNext in $pkgNext; do

Test example
```sh
#!/usr/bin/env bash

set -eu
set -o pipefail

orig() {
    local pkgNext
    for pkgNext in $(< "$1"); do
        echo -n " [$pkgNext]"
    done
    echo
}

new() {
    local pkgNext
    read -r -d '' pkgNext < "$1" || true
    for pkgNext in $pkgNext; do
        echo -n " [$pkgNext]"
    done
    echo
}

printf 'foo   ba\\r   baz\nabc def\n\n123' > /tmp/testfile1
printf 'foo   ba\\r   baz\nabc def\n\n123\n' > /tmp/testfile2

echo orig
orig /tmp/testfile1
orig /tmp/testfile2
echo new
new /tmp/testfile1
new /tmp/testfile2
```

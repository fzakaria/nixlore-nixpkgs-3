From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Avoid subshells
Date: Fri, 20 Sep 2019 04:02:49 +0000
Message-ID: <69131.rc326463868@nixpkgs.nixlore.dev>
In-Reply-To: <69131.patch.42482a1d60c5@nixpkgs.nixlore.dev>
References: <69131@nixpkgs.nixlore.dev> <69131.patch.42482a1d60c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69131#discussion_r326463868
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -71,21 +73,18 @@ _callImplicitHook() {
> [...]
> +        set +u
> +        source "$hookName"
> +    elif [ -n "${!hookName:-}" ]; then
> +        set +u
> +        eval "${!hookName}"
> +    else
> +        return "$def"
> +    fi

Comment on `_callImplicitHook`:
This is tricky. Following assumption is taken:
`$hookName` can't be an alias, builtin or keyword. It's either a function, or a file, or a variable, or the default value is returned.

Test example
```sh
#!/usr/bin/env bash

set -eu
set -o pipefail

orig() {
    local hookName=$1
    case "$(type -t "$hookName")" in
        (function|alias|builtin) echo function;;
        (file) echo file;;
        (keyword) :;;
        (*) if [ -z "${!hookName:-}" ]; then
            echo default
        else
            echo variable
        fi;;
    esac
}

new() {
    local hookName=$1
    if declare -F "$hookName" > /dev/null; then
        echo function
    elif type -p "$hookName" > /dev/null; then
        echo file
    elif [ -n "${!hookName:-}" ]; then
        echo variable
    else
        echo default
    fi
}

dummyfunc() { :; }
dummyvar=value

echo orig
orig dummyfunc
orig ./05.sh
orig bash
orig dummyvar
orig nonexistent
echo
echo new
new dummyfunc
new ./05.sh
new bash
new dummyvar
new nonexistent
```

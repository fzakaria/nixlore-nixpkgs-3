From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Avoid subshells
Date: Fri, 20 Sep 2019 04:05:50 +0000
Message-ID: <69131.rc326464246@nixpkgs.nixlore.dev>
In-Reply-To: <69131.patch.42482a1d60c5@nixpkgs.nixlore.dev>
References: <69131@nixpkgs.nixlore.dev> <69131.patch.42482a1d60c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69131#discussion_r326464246
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -96,7 +95,7 @@ _callImplicitHook() {
>  # hooks exits the hook, not the caller. Also will only pass args if
>  # command can take them
>  _eval() {
> -    if [ "$(type -t "$1")" = function ]; then
> +    if declare -F "$1" > /dev/null 2>&1; then

Test example
```sh
#!/usr/bin/env bash

set -eu
set -o pipefail

orig() {
	local rc=0
	[ "$(type -t "$1")" = function ] || rc=$?
	echo $rc
}

new() {
	local rc=0
	declare -F "$1" > /dev/null 2>&1 || rc=$?
	echo $rc
}

dummyfunc() { :; }
alias dummyalias=dummyfunc
dummystmt='if [ -z "$noAuditTmpdir" -a -e "$prefix" ]; then auditTmpdir "$prefix"; fi'

echo orig
orig dummyfunc
orig dummyalias
orig echo
orig pwd
orig "$dummystmt"
echo
echo new
new dummyfunc
new dummyalias
new echo
new pwd
new "$dummystmt"
```

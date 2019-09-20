From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Avoid subshells
Date: Fri, 20 Sep 2019 03:57:18 +0000
Message-ID: <69131.r290944078@nixpkgs.nixlore.dev>
In-Reply-To: <69131@nixpkgs.nixlore.dev>
References: <69131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69131#pullrequestreview-290944078
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comment on commit: `setup.sh: avoid subshells: shopt -po nounset`:

TL;DR: replacing
```sh
local oldOpts="$(shopt -po nounset)"
# ...
eval "$oldOpts"
```
with
```sh
local oldOpts="-u"
shopt -qo nounset || oldOpts="+u"
# ...
set "$oldOpts"
```
Test example
```sh
#!/usr/bin/env bash

set -eu
set -o pipefail

orig() {
	local oldOpts="$(shopt -po nounset)"
	echo -n "... "
	eval "$oldOpts"
}

new() {
	local oldOpts="-u"
	shopt -qo nounset || oldOpts="+u"
	echo -n "... "
	set "$oldOpts"
}

echo orig
set -u; orig; shopt -po nounset || true
set +u; orig; shopt -po nounset || true
echo
echo new
set -u; new; shopt -po nounset || true
set +u; new; shopt -po nounset || true
```

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: init at 1.6.0
Date: Sat, 09 Nov 2019 08:06:08 +0000
Message-ID: <73087.c552077106@nixpkgs.nixlore.dev>
In-Reply-To: <73087@nixpkgs.nixlore.dev>
References: <73087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73087#issuecomment-552077106
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! I tried to figure this out last night with no luck. I have 1 comment:

What I was trying to do, based on other packages I saw that use node2nix, was writing a script such as this:
```sh
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p nodePackages.node2nix jq

set -eu -o pipefail

if [ "$#" -ne 1 ] || [[ "$1" == -* ]]; then
	echo "Usage: $0 <git release tag>"
	exit 1
fi

TEXLAB_WEB_SRC="https://raw.githubusercontent.com/latex-lsp/texlab/$1"
# We use curl and `jq` inorder to make the `devDependencies` normal `dependencies`
curl --silent "$TEXLAB_WEB_SRC/src/citeproc/js/package.json" | \
	jq '. + {"dependencies": .devDependencies} | del(.devDependencies)' > package.json

wget "$TEXLAB_WEB_SRC/src/citeproc/js/package-lock.json" -O package-lock.json

node2nix \
	--nodejs-10
	-i package.json -l package-lock.json \
	--composition citeproc-packages.nix \
	-e ../../../development/node-packages/node-env.nix
```
However, from the diff of this PR it seems that you added a `package.json` from the repo and ran the node2nix script of all node packages. I'm talking about this script:

https://github.com/NixOS/nixpkgs/blob/5e70be026ee4eb05ed1c25d659848ab2f7102100/pkgs/development/node-packages/generate.sh

Right?

Maybe we can at least take the idea of this script to automate the `package.json` and `package-lock.json` download procedure?

Oh and also, the PR doesn't use `package-lock.json` now, right? I think we should..

> @doronbehar I added you as a maintainer, is that ok with you?

Yes!

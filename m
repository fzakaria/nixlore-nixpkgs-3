From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Sun, 20 Oct 2019 23:43:52 +0000
Message-ID: <71375.rc336805323@nixpkgs.nixlore.dev>
In-Reply-To: <71375.rc336724583@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.rc336724583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r336805323
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/nix-version.patch b/pkgs/development/tools/jq/nix-version.patch
> @@ -0,0 +1,25 @@
> [...]
> +-if git rev-parse --verify -q jq-1.0 > /dev/null 2>&1; then
> +-    git describe --tags --match 'jq-*' --dirty | sed 's/^jq-//'
> +-else
> +-    b=`git rev-parse --abbrev-ref HEAD`
> +-    c=`git describe --always --dirty`
> +-    echo "${b}-${c}"
> +-fi
> ++echo "@version@"

They handle this in the tarball by manually replacing the strings, as far as I can tell. There's nothing in the repository to automate it in a release. Replacing the script covers us more if usage is extended (patch this vs. patch each new place they call it to find the version).

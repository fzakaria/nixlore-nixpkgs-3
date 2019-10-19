From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Sat, 19 Oct 2019 06:27:15 +0000
Message-ID: <71375.rc336724583@nixpkgs.nixlore.dev>
In-Reply-To: <71375.patch.2fa23b4b0e9a@nixpkgs.nixlore.dev>
References: <71375@nixpkgs.nixlore.dev> <71375.patch.2fa23b4b0e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375#discussion_r336724583
X-GitHub-Login: Mic92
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

How do they solve this in the tarball version?

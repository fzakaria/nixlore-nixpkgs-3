From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macvim fails to install
Date: Mon, 18 Nov 2019 01:04:10 +0000
Message-ID: <73514.c554810141@nixpkgs.nixlore.dev>
In-Reply-To: <73514@nixpkgs.nixlore.dev>
References: <73514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73514#issuecomment-554810141
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally I'd suggest using `nix-review` to build it, but that builds with the sandbox and macvim can't build with the full sandbox (it requires the sandbox to be off or in `relaxed`).

Given that, what you can do is just check out the PR branch. If you have a git checkout of nixpkgs this can be done with `git fetch origin pull/73592/HEAD && git checkout FETCH_HEAD`. Then you can run `nix-build -A macvim .` to build macvim from that checkout. If this succeeds it'll create a `result` symlink in the current directory that contains the build results. You could in theory install this into your environment too if you like, with `nix-env -i ./result`.

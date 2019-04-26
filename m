From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: add .desktop file and use high-res app icon
Date: Fri, 26 Apr 2019 10:23:58 +0000
Message-ID: <59915.c487009023@nixpkgs.nixlore.dev>
In-Reply-To: <59915@nixpkgs.nixlore.dev>
References: <59915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59915#issuecomment-487009023
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally got a chance to look at this. The tl;dr is that I updated the hash to `1jqrdv4wy18shg1fdabdb421232hg5micphkixcyzxd1lrmvadg0` and `nix-review` is now happy.

More context:

`nix-build` was happy with either hash. In fact, I've been building my system packages from a local branch with the "bad" hash for the past few days and it's been working fine. `nix-build` _does_ complain if I change the hash to some other value.

`nix-review`, on the other other hand, would only work with `1jqrdv4wy18shg1fdabdb421232hg5micphkixcyzxd1lrmvadg0`. Not sure what it's doing differently to `nix-build`; I'll have to look into that.

Compounding my testing was the fact that `nix-review wip` would fail to build the package every time with a "patch failed to apply" error. The only way I could get it to build was to commit my changes and use `nix-review rev`. Again, something I need to figure out as it took a while for me to realise that the error had nothing to do with the patch.

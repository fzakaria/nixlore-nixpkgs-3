From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwsafe stopped working
Date: Fri, 13 Apr 2018 14:33:49 +0000
Message-ID: <38727.c381154755@nixpkgs.nixlore.dev>
In-Reply-To: <38727@nixpkgs.nixlore.dev>
References: <38727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38727#issuecomment-381154755
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. The hash is identical to mine, so we should be looking at the exact same build. One possible explanation is some kind of impurity (a dependency that is not explicitly listed) which results in a non-deterministic build. These are rare but unfortunately difficult to debug.

One thing you might try is `sudo nix-build '<nixpkgs>' -A pwsafe --repair`
and see if that changes anything.

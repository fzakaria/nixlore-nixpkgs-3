From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl warning: setting locale failed
Date: Fri, 19 Jul 2019 12:22:19 +0000
Message-ID: <8398.c513208734@nixpkgs.nixlore.dev>
In-Reply-To: <8398@nixpkgs.nixlore.dev>
References: <8398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8398#issuecomment-513208734
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a comment here, at least for future me.

When updating NixOS, `mosh` no longer works and raises the issue mentioned above.
The solution is to update `mosh` as well, with `nix-env -u mosh --leq` to update its `perl` dependency and fix this issue, as it is installed in user-land and not with NixOS.

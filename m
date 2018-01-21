From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Oracle JDK 8 gets upgraded to Oracle JDK 9 on `nix-env -u`
Date: Sun, 21 Jan 2018 10:23:30 +0000
Message-ID: <34005.c359237928@nixpkgs.nixlore.dev>
In-Reply-To: <34005@nixpkgs.nixlore.dev>
References: <34005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34005#issuecomment-359237928
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -u` has the same problem as `nix-env -i` without `-A`. See https://nixos.wiki/wiki/FAQ/nix-env_-iA for details; if you want to have a declarative specification of which packages to have installed, I'd suggest creating an overlay like [LnL's](https://gist.github.com/LnL7/570349866bb69467d0caf5cb175faa74) and running `nix-rebuild` to update your software.

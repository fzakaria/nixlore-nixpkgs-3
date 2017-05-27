From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild does not cache the expressions tarball, making nixos hard to use on without internet or on slow/intermittent connections
Date: Sat, 27 May 2017 11:11:29 +0000
Message-ID: <26149.c304445524@nixpkgs.nixlore.dev>
In-Reply-To: <26149@nixpkgs.nixlore.dev>
References: <26149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26149#issuecomment-304445524
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can run `nix-channel --update` to redownload the tarball, then `nixos-rebuild switch` will use the newer version even if invoked without `--upgrade`. See [the relevant manual section](https://nixos.org/nixos/manual/index.html#sec-upgrading).

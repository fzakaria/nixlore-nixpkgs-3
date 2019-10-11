From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fix target-host using fish
Date: Fri, 11 Oct 2019 12:36:52 +0000
Message-ID: <70734.c541046432@nixpkgs.nixlore.dev>
In-Reply-To: <70734@nixpkgs.nixlore.dev>
References: <70734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70734#issuecomment-541046432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fish is not POSIX-compatible. 

Is there any requirement that ssh must use a POSIX shell for non-interactive cases? In that case we should probably fix `users.defaultUserShell`. 

Calling `$remoteNix/nix-copy-closure` directly might work but it would require much wider rewrite.

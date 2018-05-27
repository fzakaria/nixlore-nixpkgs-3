From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imperative containers broken on 18.03/nixos-unstable
Date: Sun, 27 May 2018 11:30:36 +0000
Message-ID: <40355.c392323868@nixpkgs.nixlore.dev>
In-Reply-To: <40355@nixpkgs.nixlore.dev>
References: <40355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40355#issuecomment-392323868
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: opening lock file '/nix/var/nix/db/big-lock': Read-only file system

That’s the error messages you get when you try using nix `1.11` together with `2.0`.
I suspect inside the imperative containers there might be a different version running than outside?

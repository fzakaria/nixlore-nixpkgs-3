From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tk-8.6.6: demos/hello: exec: wish8.6: not found
Date: Tue, 13 Apr 2021 06:37:11 +0000
Message-ID: <31311.c818480218@nixpkgs.nixlore.dev>
In-Reply-To: <31311@nixpkgs.nixlore.dev>
References: <31311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31311#issuecomment-818480218
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-shell -p tk

works fine, as the shell puts wish on the shells search path.

nix-build '<nixpkgs>' -A tk

however, wish cannot be found.

Probably just needs a postpatch patchinplace of the demo files... I'll take a look see.

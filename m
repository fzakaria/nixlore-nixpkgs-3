From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: fix fusermount: executable file not found
Date: Mon, 17 Jul 2017 22:38:23 +0000
Message-ID: <27437.c315905554@nixpkgs.nixlore.dev>
In-Reply-To: <27437@nixpkgs.nixlore.dev>
References: <27437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27437#issuecomment-315905554
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs Oh, yeah, right, so this should rather be solved by the NixOS module?

@apeyroux Sorry, you would have to use `$bin` instead of `$out` for `wrapProgram`. But as @bennofs this is indeed no the correct solution.

I'm wondering now why you even have this problem as the security wrappers module at `nixos/modules/security/wrappers/default.nix` already unconditionally adds the `fusermount` wrapper and thus makes it available on every NixOS system.

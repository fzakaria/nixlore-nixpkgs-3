From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `stack exec` fails to find installed executables (nix support enabled)
Date: Wed, 04 Jan 2017 01:34:57 +0000
Message-ID: <21494.c270274156@nixpkgs.nixlore.dev>
In-Reply-To: <21494@nixpkgs.nixlore.dev>
References: <21494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21494#issuecomment-270274156
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anderspapitto, and you are exactly right!

The combination of:
1. `nix: enable: false`, and
2. `system-ghc: true`
..is precisely enough to make stack find the nix-provided executables!

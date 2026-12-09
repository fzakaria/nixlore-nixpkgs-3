From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc1001: init at 10.0.1-rc1
Date: Wed, 09 Dec 2026 06:06:39 +0000
Message-ID: <589534.c7542105023@nixpkgs.nixlore.dev>
In-Reply-To: <589534@nixpkgs.nixlore.dev>
References: <589534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589534#issuecomment-7542105023
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209060639.My5GZwmDhB5srZo1IqvkDeEKaaXb8tXZLIXdpE62JXA@z>

@sternenseemann Actually wouldn't the right solution be to:
1. Drop the current configuration-10.0.x.nix from this PR
2. Instead rename the existing 9.16 to 10.0: `git mv configuration-ghc-9.16.x.nix configuration-ghc-10.0.x.nix`
3. Then copy the `configuration-ghc-10.0.x.nix` to `configuration-ghc-10.2.x.nix` and point ghcHEAD to use the 10.2 file?

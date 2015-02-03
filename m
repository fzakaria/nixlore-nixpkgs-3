From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use GHC 7.10.1-RC2 with xmonad (or any environment)
Date: Tue, 03 Feb 2015 17:17:40 +0000
Message-ID: <6015.c72692484@nixpkgs.nixlore.dev>
In-Reply-To: <6015@nixpkgs.nixlore.dev>
References: <6015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6015#issuecomment-72692484
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. The problem is that some well-known troublemaker has broken the GHC 7.10.1 derivation in https://github.com/NixOS/nixpkgs/commit/a9b774204b6570593635cfb9f46b20cc2f9246f1: Nix and the compiler disagreed on its version number, and as a result the wrapper script failed to symlink the compiler's base libraries into the generated environment. That issue has been fixed in 86753ed.

The current `master` branch should work fine for you.

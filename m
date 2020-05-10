From: "russetrob" <russetrob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (staging) systemd fails to cross compile to arm
Date: Sun, 10 May 2020 18:15:31 +0000
Message-ID: <86644.c626367532@nixpkgs.nixlore.dev>
In-Reply-To: <86644@nixpkgs.nixlore.dev>
References: <86644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86644#issuecomment-626367532
X-GitHub-Login: russetrob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly, I assume you did check the resulting package runs on arm? I'd be suspicious it's not cross-compiling at all!
You could approach the problem the other way, and get efi linked into the arm build.
For this you'd need to find out why your linker can't understand "arm" as machine name. For instance on a mingw build of ld to cross compile to arm, ld accepts machine of "arm".
You might need to hack the linker command to take option "-marmelf".
It might help take the linker and run "/nix/store/k930l9lckxjf4zmafv4aapvdbd2sibmj-gcc-wrapper-9.3.0/bin/ld --help"  the output should specify emulations and output formats supported (Probably a good idea to paste it here, for cross-compile experts to mull over).

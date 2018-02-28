From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.exa fails to compile on macOS
Date: Wed, 28 Feb 2018 23:43:45 +0000
Message-ID: <36140.c369423127@nixpkgs.nixlore.dev>
In-Reply-To: <36140@nixpkgs.nixlore.dev>
References: <36140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36140#issuecomment-369423127
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~FWIW the breakage in git2-rs (which is the fundamental problem) seems to be traced back to the build process finding `/opt/local/include/iconv.h` on my system but linking against `/usr/lib/libiconv.dylib`. I thought Nix was supposed to prevent this sort of external dependency leakage into the build process.~~

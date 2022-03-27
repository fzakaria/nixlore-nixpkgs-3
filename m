From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLD linker does not have required nixpkgs wrapper script and flags
Date: Sun, 27 Mar 2022 22:17:24 +0000
Message-ID: <24744.c1080030544@nixpkgs.nixlore.dev>
In-Reply-To: <24744@nixpkgs.nixlore.dev>
References: <24744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24744#issuecomment-1080030544
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you make it work in the end exactly ?
On ubuntu I tried the following
- having `RUSTFLAGS="-Clink-arg=-fuse-ld=lld"` (not inside the cargo config, but as an env var).
- As a build input, I added `llvmPackages.bintools` . I still ran into some linker errors.
Just wondering if you have more knowledge on this.

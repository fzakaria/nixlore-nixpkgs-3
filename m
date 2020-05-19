From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bintools-wrapper puts target binaries on the build system's path
Date: Tue, 19 May 2020 00:33:30 +0000
Message-ID: <87724.c630505900@nixpkgs.nixlore.dev>
In-Reply-To: <87724@nixpkgs.nixlore.dev>
References: <87724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87724#issuecomment-630505900
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the issue is that `binutils-wrapper` [propagates the target libc](https://github.com/NixOS/nixpkgs/blob/0f5ce2fac0c726036ca69a5524c59a49e2973dd4/pkgs/build-support/bintools-wrapper/default.nix#L259), even if buildHost != targetHost, and therefore it ends up on the GCC builder's path.

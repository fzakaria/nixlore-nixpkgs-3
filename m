From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Mon, 28 Jan 2019 13:47:38 +0000
Message-ID: <53668.c458138333@nixpkgs.nixlore.dev>
In-Reply-To: <53668@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#issuecomment-458138333
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a concrete example, I ran across this issue when a Meson-based build that worked fine on my NixOS system failed on my coworker's Debian system, because he happened to have `/usr/lib/libfoo.a` and Meson uses the Clang library search paths to find and replace libraries in the linker command line.

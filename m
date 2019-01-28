From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Mon, 28 Jan 2019 13:45:44 +0000
Message-ID: <53668.c458137730@nixpkgs.nixlore.dev>
In-Reply-To: <53668@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#issuecomment-458137730
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Non-existent directories are invalid.  We can make an empty derivation or something to point to — or point it to clang itself — but then we need to make further modifications to make sure all the gcc libraries (e.g. libstdc++) are found, which is currently done implicitly through the sysroot.

We don't want the compiler to be looking in global directories like `/lib` and `/usr/lib`, because this is impure.  It means that, for example, `nix-shell --pure` or builds without sandboxing can exhibit impure behaviour where they succeed/fail based on external system libraries, which is a big issue for a reproducible build system.

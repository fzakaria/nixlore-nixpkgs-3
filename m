From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris on mac needs some additions in the wrapper
Date: Wed, 26 Dec 2018 15:25:43 +0000
Message-ID: <52796.c449981308@nixpkgs.nixlore.dev>
In-Reply-To: <52796@nixpkgs.nixlore.dev>
References: <52796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52796#issuecomment-449981308
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @marsam , looks like clang part is good however I still need to export `NIX_x86_64_apple_darwin_CFLAGS_COMPILE`.

Also, on a different project I get `ld: library not found for -lgmp` unless I set `export NIX_x86_64_apple_darwin_CFLAGS_LINK="-L/nix/store/ac3ldds9ph2wka4lbwcb1q1glfcxx7sh-gmp-6.1.2/lib"`

The original project that I posted this project about doesn't work with the latest nixpkgs so it's difficult to check this, I will create a branch of the old nixpkgs with this change rather than upgrading everything and check against the original project as well.

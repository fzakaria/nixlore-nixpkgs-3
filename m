From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Mon, 23 Oct 2017 16:35:46 +0000
Message-ID: <30670.c338718972@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-338718972
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar non-nix-shell/derivation usage is already pretty broken with the non-standard things we do. And the way this works on most distros---hard-coding a bunch of standard-library-specific information into the compiler itself is also unsavory.

The only good solution I see would a `ccWithPackages` like `ghcWithPackages`: basically do what the `cc-wrapper` and `setup.sh` accomplish within a wrapper script.

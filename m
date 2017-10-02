From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Mon, 02 Oct 2017 22:53:41 +0000
Message-ID: <29396.c333688023@nixpkgs.nixlore.dev>
In-Reply-To: <29396@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#issuecomment-333688023
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, I'd like to rename this `utils-wrapper`, and `stdenv.cc.utils`. "cctools + GNU binutils" is also wrapped, and isn't "GNU Binutils" so I think a name like "utils" would be better.

Changing this PR for that rename will be dull and tedious, however, so please let me know what you all think!

A related change would be changing build-time uses of `binutils` to `stdenv.cc.utils`; only the very few runtime uses would stay `binutils`.

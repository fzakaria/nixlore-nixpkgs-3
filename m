From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: 0.22.1 -> 0.23.0
Date: Sun, 16 Apr 2017 17:46:39 +0000
Message-ID: <24939.c294364509@nixpkgs.nixlore.dev>
In-Reply-To: <24939@nixpkgs.nixlore.dev>
References: <24939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24939#issuecomment-294364509
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, they must have switched to dlopen for some reason. A wrapper seems reasonable to me. I wouldn't bother trying to pass through an externally set LIBCLANG_PATH.

Note that, per the comment I left in default.nix, an ideal wrapper script would also inject $NIX_CFLAGS_COMPILE so includes work. It'd be great to fix that while you're at it. This is a little tricky (requires some argument parsing) because if the user passes `-- ...` explicitly, then the real binary needs to be invoked with `-- $NIX_CFLAGS_COMPILE ...` so as not to duplicate the `--` and also avoid inadvertently clobbering flags.

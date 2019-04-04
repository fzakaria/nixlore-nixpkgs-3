From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 04 Apr 2019 04:02:12 +0000
Message-ID: <43795.c479741731@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-479741731
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added `--ghc-option=-g --ghc-option=-optc-g --disable-library-stripping --disable-executable-stripping` to the `xmonad =` flag overrides and analysed the differences in symbols with `nm`; results:

https://gist.github.com/nh2/b6e0c80047e96b80d8a57e56ba997e83

You can see that it does work: A whole range of `xcb_*` functions could be cut away, as well as libc functions like `utimensat` and `dlopen`.

It probably requires a lot of C libraries used to really see an effect of `-ffunction-sections` on Haskell executables; likely the effect is much larger on pure-C libraries.

@matthewbauer We should try it on some statically linked C binary, like `git` or similar.

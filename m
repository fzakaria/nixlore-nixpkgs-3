From: "noloader" <noloader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geckodriver is broken on master
Date: Wed, 17 Apr 2019 01:44:53 +0000
Message-ID: <35301.c483905203@nixpkgs.nixlore.dev>
In-Reply-To: <35301@nixpkgs.nixlore.dev>
References: <35301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35301#issuecomment-483905203
X-GitHub-Login: noloader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An FYI... It looks like version 21 (https://github.com/mozilla/geckodriver/archive/v0.21.0. tar.gz) compiles as expected. versions 16-20 have compile problems. I did not try version 15 of the driver.

Unfortunately, version 21 breaks in another way:

```
   Compiling miniz_oxide v0.2.1
error: `impl Trait` in argument position is experimental (see issue #34511)
    --> /root/.cargo/registry/src/github.com-1ecc6299db9ec823/miniz_oxide-0.2.1/src/deflate/core.rs:2030:20
     |
2030 |     callback_func: impl FnMut(&[u8]) -> bool,
     |                    ^^^^^^^^^^^^^^^^^^^^^^^^^

error: aborting due to previous error

error: Could not compile `miniz_oxide`.
warning: build failed, waiting for other jobs to finish...
```

Man this language blows. I'll never understand the "let's embrace bleeding edge" because things mostly don't work...

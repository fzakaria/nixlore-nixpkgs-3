From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iterm2: fix build
Date: Sat, 30 Mar 2019 04:52:27 +0000
Message-ID: <58517.c478207307@nixpkgs.nixlore.dev>
In-Reply-To: <58517@nixpkgs.nixlore.dev>
References: <58517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58517#issuecomment-478207307
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this build be fixed on hydra/ofborg (which don't have xcode) by making it use `xcbuild`?

Good question! I didn't know Nixpkgs had support for this.

It looks like building with xcbuild requires using Foundation headers for macOS 10.10 [1]. iTerm 2 fails to build with these headers because iTerm 2 depends on some features in Foundation introduced in macOS 10.11 or 10.12:
```
In file included from /Users/strager/tmp/Projects/iTerm2/image_decoder/image_decoder.m:11:
/Users/strager/tmp/Projects/iTerm2/image_decoder/iTermSerializableImage.h:15:22: error: type arguments cannot be applied to non-parameterized class 'NSMutableArray'
@property(nonatomic) NSMutableArray<NSNumber *> *delays;
                     ^             ~~~~~~~~~~~~
```
I started building with xcbuild atop #56744. (It'll probably take an entire day to build the whole world on my poor MacBook...) I think my PR should not be blocked on that PR though.

[1] https://github.com/NixOS/nixpkgs/blob/aaae785f90393d108707b2f49214ed3f721fece3/pkgs/os-specific/darwin/apple-sdk/default.nix#L14

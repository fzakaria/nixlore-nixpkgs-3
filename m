From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 22 Mar 2019 12:37:51 +0000
Message-ID: <43795.c475605590@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-475605590
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on `hslua` contributed by @dtzWill:

> * [x] `pandoc` (CC @jgm)
>     * [working](https://github.com/nh2/static-haskell-nix/blob/master/survey/default.nix#L335) but this [`hslua` test case segfault](https://github.com/hslua/hslua/issues/67) might mean some functionality will crash
>       * a workaround [appears available](https://github.com/hslua/hslua/issues/67#issuecomment-475497466) by increasing musl's small-by-default stack size

This workaround may be generally applicable to potentially other applications that crash unexpectedly with musl (but so far we've encountered no such cases).

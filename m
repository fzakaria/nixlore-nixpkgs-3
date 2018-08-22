From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 22 Aug 2018 10:16:21 +0000
Message-ID: <43795.c414984065@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-414984065
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 15% of their packages don't support static linkage (I grepped for the following:)

@dezgeg Can you elaborate a bit more on what that grep / `needs a toolchain w/ dynamic library` exactly means?

I am confused because `libkrb5 needs a toolchain w/ dynamic library` -- in https://github.com/NixOS/nixpkgs/pull/43870/files#diff-ec356e56a00da46032d5dfbd16326bd6R30 I pass `"--enable-static" "--disable-shared"` to `krb5` to build static libs and that seems to work fine.

Does the message refer to the _build toolchain_ needing to provide dynlib facilities, but after the build is done, that's not needed any more? If yes, that seems OK to me: It would be annoying but acceptable to have to provide a dynlib capable build toolchain, as long as we can eventually produce static libs/exes for things that build on top of them.

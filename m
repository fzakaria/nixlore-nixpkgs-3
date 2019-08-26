From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: introduce binPath
Date: Mon, 26 Aug 2019 21:04:49 +0000
Message-ID: <67392.c525032067@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392#issuecomment-525032067
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the name could be more descriptive like `lib.getDefaultExecutable` or maybe just `lib.getExecutable`

Ehh, it's a bit long...


> This function is going to fail a lot of times due to the missing file, it's seems like a slippery slope.

Well, the _function_ can't fail, but I get what you mean. I'm not sure that it's much worse than doing it manually, but I guess it _is_ akin to a partial function in some sense.

> extend stdenv to assert drv.defaultExecutable exists at build time, so then only those packages that define that attribute can use the shortcut.

:+1: I like this. Then we can, for example, require `ExecStart` to be defined iff there is no default binary for the `options.package`.

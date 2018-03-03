From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add enableIfSupported helper
Date: Sat, 03 Mar 2018 15:33:49 +0000
Message-ID: <36226.c370156112@nixpkgs.nixlore.dev>
In-Reply-To: <36226@nixpkgs.nixlore.dev>
References: <36226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36226#issuecomment-370156112
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we have a combinatorial explosion of kind of inputs. Build-host-target combinations, propagation, optionality…
>
> I would prefer to have as much of this madness as possible to be supported inside a single input list, with splitting it being optional.

I agree that can be a bit of a problem, but

- I'm not sure single list idea can be reasonably implemented. How would you distinguish between using a tool like `pkgconfig` at build time from linking against a lib it provides to and using it at run time in a single list?

- I fear that you would end up pushing most of that combinatorial explosion into filtering (i.e. onto derivation authors).

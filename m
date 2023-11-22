From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Wed, 22 Nov 2023 20:17:55 +0000
Message-ID: <18995.c1823454329@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-1823454329
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Bjørn Forsman ***@***.***> writes:

> AFAIR, nobody had a good solution to this issue until october this year: #18995 (comment). Someone
> "just" have to take that idea and apply it to the compiler wrapper?

I just took a look - I think this issue is to do with the flags
"baked in" to GCC when its built and therefore cannot be overriden
with environment variables, especially cause the program being built
would set $CFLAGS etc for itself. I think the solution is a different
GCC derivation for the builder environment, and a setting in nix shell
to choose a "normal" GCC or the one with the extra flags.

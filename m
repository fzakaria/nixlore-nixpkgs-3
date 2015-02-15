From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 20:21:35 +0000
Message-ID: <6342.c74434838@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74434838
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> About the propagatedBuildInputs issue, that may be due to incorrect/incomplete documentation. It works like documented for perl, python and other other interpreted languages, but not for compiled languages, AFAIK. So just change propagatedBuildInputs to buildInputs.

Ok.

(As a side note, do you have some hints as to why differentiates behavior between compiled and interpreted languages?)

> I guess it's wrapProgram that lacks some error checking and silently fails. It should be --prefix PATH : $prog/bin. Mind the ':' with surrounding spaces.

Ok.
Fixed.

Thanks.

## 

It still fails the same way (in all the possible combinations of the fixes you propose)

Still, `avr-gcc` and `avrdude` seems not to be live in the same profile generation as microscheme.
I guess it's possible to pollute one's environment with too many trials and error, don't you think?

## 

I believe we need to keep the `propagatedBuildInputs` though:

Listing the closure of microscheme with installed microscheme with the `propagatedBuildInputs` on, we have the right dependencies:

``` sh
# tony at dagobah in ~/repo/perso/nixpkgs on git:add-microscheme x [21:14:20]
$ nix-store -qR $(which microscheme)
/nix/store/khd56lwgqk5n1jm9y2gysabcp5n6qnb7-avrdude-6.1
/nix/store/xjxvfdx5awyjhv0zzah35h401f094fbv-avr-gcc-libc
/nix/store/x56lws7y1p511gmidm84vgyh59h8qnmc-microscheme-2015-02-04
```

Without, we do not have them.

But still somehow, does not work...
I will try to clean some more...

Thanks.

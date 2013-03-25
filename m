From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Mon, 25 Mar 2013 18:01:45 +0000
Message-ID: <386.c15410004@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-15410004
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Mar 24, 2013 at 04:45:41AM -0700, Vladimír Čunát wrote:

> Really proper solution can only by **disabling** access to unwanted paths. On NixOS we don't have /usr, when building as a root one can switch to nix using chroot builds. For the other cases, I know only the dirty way through LD_PRELOADing some sandboxing libc wrapper.

I think that previously the rule has been that the package recipes shouldn't
even try to look at /usr, whenever possible.

Maybe it's hard to achieve with perl, I don't know.

In any case, any user experiencing this problem has the best test case, to
try to fix it. :) Feel free to modify the expression and submitting a patch.

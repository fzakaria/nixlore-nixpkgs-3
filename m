From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] display/desktop managers: change enable to enums
Date: Mon, 15 Aug 2016 20:52:43 +0000
Message-ID: <15096.c239925597@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096#issuecomment-239925597
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes 

> default desktopManager that depends on the order of imports

The order of imports is undefined, in the module system specification, as it can be cheated by importing the same module from else-where.

If the order is important, then the `mkOrder` properties should be used, such as `mkBefore` / `mkAfter` properties. https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix#L464-L470

> possibility to set multiple contradictory enable options to true at the same time. 

This should be guarded by assertions, which are suggesting how to fix things.  Note that the module system cannot add modularity if the underlying program that it maps to does not support it.  In such cases, assertions should prevent us from even generating configurations in such cases.  The error would be to detect the error after a valid evaluation.

> […] And in other module we extend the type […]

Note that today we can already extend option declaration with non-conflicting option declarations.  The `enum` type is not modular, as it only allow a finite set of options.  Maybe we should add a `typeMerge` function to types which would give us the ability to merge types from multiple option declarations, Thus making enum modular.

There is already a special case implemented for submodules modules.

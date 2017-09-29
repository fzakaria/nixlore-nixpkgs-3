From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Fri, 29 Sep 2017 13:07:48 +0000
Message-ID: <27319.c333121318@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-333121318
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please revert. This makes an already bad idea (`makeOverridable`) even more complicated. For example, the full description of `makeOverridableWithInterface` is:
```
  # A more powerful version of `makeOverridable` with features similar
  # to `makeExtensibleWithInterface`.
```
WTF does that mean? What is `makeExtensibleWithInterface`? It's not like the code is self-explanatory, with all the selfs and supers and functors and dynamic attributes etc. 

Regarding performance metrics, we have those, and they show a significant spike starting today: https://hydra.nixos.org/job/nixpkgs/trunk/metrics#tabs-charts. E.g. `nix-env.qa.allocations` went from 374 MB to 631 MB.

The claim that reverts are cheap is false in my experience; once changes like these are in and other commits start building on them, it quickly becomes very hard to untangle them.

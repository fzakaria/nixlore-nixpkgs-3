From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Wed, 29 Aug 2018 19:07:46 +0000
Message-ID: <45727.c417069829@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-417069829
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree on getting rid of meta.available as much as possible. IMO it is much clearer to be more specific when something is 'available' and include the condition directly. ```libseccomp.meta.available``` and ```kexectools.meta.available``` are two cases where it is legitimate to use and in those cases I think it would be best to replace with ```any (x: x == stdenv.system) libseccomp.meta.platforms``` and ```any (x: x == stdenv.system) kexectools.meta.platforms```. This gets more complicated by the fact that there are other things like ```badPlatforms``` (which IMO should be replaced with ```subtractLists platforms.riscv platforms.linux``` so that ```platforms``` is the one true value).

> Since there's a demand now, let's just implement `meta.supported`.

I think that's a bad idea. It doesn't make sense to put these things in meta in the first place. Let's just use ```any (x: x == stdenv.system) pkg.meta.platforms```. ```meta``` should avoid calculated values as much as possible.

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: undefine LD per default in builder
Date: Sat, 09 Sep 2017 18:27:49 +0000
Message-ID: <29128.c328295276@nixpkgs.nixlore.dev>
In-Reply-To: <29128@nixpkgs.nixlore.dev>
References: <29128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29128#issuecomment-328295276
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timor In general, build systems shouldn't allowed to do their environment checks to decide these things---while not necessarily non-deterministic, it is overly dynamic and complex. Especially with cross compilation, they don't always do a very good job of choosing the right too either.

`cc` vs `ld` is a matter of completely different syntax, namely `-Wl,arg` vs plain `arg`. But `cc` vs `c++` is a more subtle matter of default linker inputs. an `-xc` or `-xc++` flag should be enough to have `cc` act as `c++` or vise-versa.

Anyways, so if cross-built perl derivations will never make sense, then I relent and `unset LD` is fine, but if not, it sounds like no one knows what `LD=$CC` will cause here?

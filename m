From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make python interpreters manylinux aware
Date: Mon, 16 Dec 2019 14:39:37 +0000
Message-ID: <75757.c566088993@nixpkgs.nixlore.dev>
In-Reply-To: <75757@nixpkgs.nixlore.dev>
References: <75757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75757#issuecomment-566088993
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we claim compatibility, all that happens is that when users use a manylinux wheel, it will fail during runtime

In our experience that isn't actually true. What will happen is that `autoPatchElfHook` is going to fail and your entire build will fail.

> All in all, I am leaning now more to removing _manylinux.py again. It makes sense when only dealing with pure builds (but we don't really need the info then either), but with impure it's harder, and at that point users are on their own anyway, so let's not hinder them.

I want to provide users the ability to make use of wheels. There _are_ packages that only provide wheel files and no source at all. Is using source packages the preferred option from our point of view? Sure, but that doesn't mean we cannot or should not provide users with the ability to make use of the manylinux feature. If a wheel is built correctly according to the spec defined in the PEP it _will_ work.

This change doesn't make python use wheel files in some sneaky fashion. The use of environment variables sure isn't air-tight but it doesn't seem likely to me that this would lead to random accidental misbehavior and runtime errors unless users explicitly set out to use some manylinux stuff that ends up failing.

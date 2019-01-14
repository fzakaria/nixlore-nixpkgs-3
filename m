From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.glances: add graph support
Date: Mon, 14 Jan 2019 08:33:48 +0000
Message-ID: <53847.c453930225@nixpkgs.nixlore.dev>
In-Reply-To: <53847@nixpkgs.nixlore.dev>
References: <53847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53847#issuecomment-453930225
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm hoping that flags / package configuration may become more discoverable in the future. It also 
scales better with multiple optional dependencies for a feature.

> although what would be really nice would be some way to express `runtimeDependencies` that doesn't trigger rebuilds.

That directly means having a "wrapper" derivation, as I suggested now with `glances`.

What we would have then are:
- `checkInputs` for testing
- `nativeBuildInputs` for building
- `installInputs` in order to install (satisfy `setup.py` requirements)
- `runtimeInputs` for optional dependencies. 

In principle we could get rid of `installInputs` if we tell `setup.py` to ignore dependencies. That, however, would make it harder to package because you need to check then yourself that you're making available all required `runtimeInputs`.

>  But wouldn't it be confusing to have two glances packages?

You could move the current `glances` expression and hide it in say a `let...in` expression.

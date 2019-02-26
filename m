From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Tue, 26 Feb 2019 05:51:02 +0000
Message-ID: <56227.c467304975@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-467304975
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `.override` might persist in cases where you really want two different versions of the same thing, but in that case `makeOverridable`-like thing should be applied explicitly, IMHO.

Wanting two versions — maybe at once — is a user decision, and if applying `makeOverride` is Nixpkgs decision, we risk having discussions about merits of overriding on specific packages.

>> Quite apart from being inefficient, it's not guaranteed that evaluation succeeds

> I'm not sure, after ae16dd1 I would think not

I think this is avoidable now, but I think there are some asserts where moving conditions to `meta.broken` got some pushback — so the question of assertions that guard evaluation of `name` is still relevant for now.

> (And I'm not sure whether @7c6f434c's things count as a module system.)

I hope not — I just use tooling (probably intended for overlays?) to avoid the need for one and just have a normal overridable package set (of packages that happen to be system components)

>  buildInputs = concatMap (x: x.buildInputs) (args.filter types.flag) ++ (args.filter types.package);

Would cross-compilation concerns make this annoyingly complicated?

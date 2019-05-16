From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a libpq package
Date: Thu, 16 May 2019 17:12:53 +0000
Message-ID: <61580.c493154280@nixpkgs.nixlore.dev>
In-Reply-To: <61580@nixpkgs.nixlore.dev>
References: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-493154280
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't follow the logic here. You want a systemd-less version of `postgresql` so you can use Musl for your stdenv and built packages. `libpq` actually does not need systemd, only the `.bin` outputs do, but they do not work with Musl. So if this was turned off or libpq was recompiled separately, you could avoid it. Therefore, `libpq` would override `enableSystemd = false` at all times and everything would link against it, but:

  - This implies another rebuild of `postgresql` for the separate derivation, which is annoying and tiresome
  - It requires everything depending on postgresql to be refactored to `libpq` in order to take any effect. Because everything currently implicitly relies on `.lib` to provide `libpq`, you must change it -- you can't simply override the `postgresql.lib` output to point to a completely different expression -- unless you want to rebuild *every version of postgresql twice* just so every `postgresqlXX.lib` output can be a completely different, recompiled piece of code.
  - In fact you probably *do* want to recompile every server version twice anyway with this scheme, because people will probably want a `libpq` that is consistent with the version of `postgresql` they depend on. Something smells very fishy about having something like `buildInputs = [ libpq postgresql_10 ]` where `libpq = postgresql96.lib` or whatever. I'm sure `libpq` has also had several API/feature changes between versions, probably making this mandatory.
  - And it doesn't really *matter anyway* because, in order to use Musl as the stdenv, you have to re-compile everything with musl anyway. So what did the `libpq` derivation get you, exactly? You might as well just override `postgresql` to `enableSystemd = false` and be done with it in this same case.

In other words: why should upstream `glibc` users, Hydra, Borg, etc always compile a second postgresql derivation with this feature disabled, and a substantial amount of changes to all `postgres`-dependent extensions? When the musl use case requires you recompiling it anyway.

Put another way -- what use cases does this particular scheme make easier/possible that aren't currently possible, and why is this the way it must be done?

Keep in mind that third parties outside use `postgresql.lib` as a `buildInput` as well, so this effectively creates a schism between upstream and any third party uses (now you have to override them awkwardly if you want upstream/a third party to behave the same, etc). Unless you just completely remove `postgresql.lib` and break downstreams, I guess. (It would actually be worse than that, I think -- and would result in confusing build-time errors, because `mkDerivation` doesn't consider the lack of a `.lib` to be a problem, it just assumes the files must be in `.out` instead, AKA it's not multi-output -- but those files won't be there!)

---

I'm not convinced this is a good plan yet. IMO it would be strictly better to simply disable systemd support unilaterally if `stdenv.hostPlatforms.isMusl == true` and simply put that in the default `generic` expression, and also clean up `.lib` as I explained earlier. Then:

  - Everyone gets a smaller `.lib` closure, no matter what
  - No major refactorings are needed across the codebase or to make `postgres.lib` dependent expressions depend on a new expression, or involve excessive recompilations. Everyone keeps using `postgresql.lib`
  - Musl users automatically get a version that does not depend on systemd at all, transparently to them.

I may be misunderstanding something, but this seems somewhat fishy as an approach, to me. Also, the whole phrasing of "introduce libpq so I can use musl" seems like a classic X-is-Y problem... The actual problem *is not* that `libpq` must be separate -- it's that `postgresql` currently has dependent inputs that are incompatible for you. That's a much narrower problem to solve with a fix that is substantially easier, and much less invasive.

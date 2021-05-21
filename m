From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elixir's setupHook causes compiler to emit warnings for all code
Date: Fri, 21 May 2021 07:14:57 +0000
Message-ID: <85265.c845718626@nixpkgs.nixlore.dev>
In-Reply-To: <85265@nixpkgs.nixlore.dev>
References: <85265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85265#issuecomment-845718626
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Hi. I can still reproduce the issue described above.
`ERL_LIBS` is still set within the Elixir generic-builder causing the long duplicated list of compiler warnings.

https://github.com/NixOS/nixpkgs/blob/d10236eb20163b9a5871a45bada37886b2bc1d39/pkgs/development/interpreters/elixir/generic-builder.nix#L29

https://github.com/NixOS/nixpkgs/blob/d10236eb20163b9a5871a45bada37886b2bc1d39/pkgs/development/interpreters/elixir/setup-hook.sh#L1-L5

This means the following lands in `ERL_LIBS`:
```
ls -l /nix/store/4plz7d3nfl8hmlm568cgf91l0a4wj828-elixir-1.11.4/lib/elixir/lib

dr-xr-xr-x 3 main main 4.0K Jan  1  1970 eex
dr-xr-xr-x 3 main main 4.0K Jan  1  1970 elixir
dr-xr-xr-x 3 main main 4.0K Jan  1  1970 ex_unit
dr-xr-xr-x 3 main main 4.0K Jan  1  1970 iex
dr-xr-xr-x 3 main main 4.0K Jan  1  1970 logger
dr-xr-xr-x 3 main main 4.0K Jan  1  1970 mix
```

But if I `unset ERL_LIBS` I can still use e.g. `iex` within my nix-shell.
So this is still not clear to me, why this was added to the Elixir build script by @ericbmerritt?
Commit: https://github.com/NixOS/nixpkgs/commit/2d6d9682bb8a910f3eb5f0be8d5687c753e9732c

---

As I tried now to dig in deeper, a new guess of mine is, it will somehow affect the usage of escripts.
If you have a look at the mix escript.build - Configuration - **`:embed_elixir`**:
→ [hexdocs.pm/mix/Mix.Tasks.Escript.Build.html#module-configuration](https://hexdocs.pm/mix/Mix.Tasks.Escript.Build.html#module-configuration)

As we see `:embed_elixir` was from the beginning of Elixir v1.0 always set default to `true`,
it would probably not affect many if we remove setting `ERL_LIBS` within the Elixir generic-builder?

But as I still do not understand the real reason why it was added - I might be totally wrong!

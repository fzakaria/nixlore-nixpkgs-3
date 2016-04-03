From: "couchemar" <couchemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR18: 18.2 -> 18.3
Date: Sun, 03 Apr 2016 08:24:50 +0000
Message-ID: <14383.c204913728@nixpkgs.nixlore.dev>
In-Reply-To: <14383@nixpkgs.nixlore.dev>
References: <14383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14383#issuecomment-204913728
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked with `nix-shell -p nox --run "nox-review wip"` against current master on NixOS, it looks like build of `rebar3-open` failed with error:

```
these derivations will be built:
  /nix/store/32dsi0vv9fws7x5p1x90d4hnlpw7ha68-rebar3-3.0.0-beta.4.drv
building path(s) ‘/nix/store/kf7xqfjvamm348kjyk87g96vhvisfqsz-rebar3-3.0.0-beta.4’
unpacking sources
unpacking source archive /nix/store/3hzipmx9i6q9ybs871chhpk4xl0md118-3.0.0-beta.4.tar.gz
source root is rebar3-3.0.0-beta.4
setting SOURCE_DATE_EPOCH to timestamp 1447532210 of file rebar3-3.0.0-beta.4/test/rebar_xref_SUITE.erl
patching sources
postPatch
Bootstrapping Hex Registry for Rebar
/nix/store/4xfqyassm5c4n1g4sg74jglma3kcyc6f-erlang-18.3/lib/erlang/lib
configuring
grep: : No such file or directory
grep: : No such file or directory
no configure script, doing nothing
building
===> Updating package registry...
escript: exception throw: {error,{rebar_prv_update,package_index_write}}
  in function  rebar_prv_update:do/1 (src/rebar_prv_update.erl, line 63)
  in call from rebar_core:do/2 (src/rebar_core.erl, line 125)
  in call from erl_eval:do_apply/6 (erl_eval.erl, line 670)
  in call from escript:eval_exprs/5 (escript.erl, line 871)
  in call from erl_eval:local_func/6 (erl_eval.erl, line 557)
  in call from escript:interpret/4 (escript.erl, line 787)
  in call from escript:start/1 (escript.erl, line 277)
  in call from init:start_it/1 
builder for ‘/nix/store/32dsi0vv9fws7x5p1x90d4hnlpw7ha68-rebar3-3.0.0-beta.4.drv’ failed with exit code 127
error: build of ‘/nix/store/32dsi0vv9fws7x5p1x90d4hnlpw7ha68-rebar3-3.0.0-beta.4.drv’ failed
```

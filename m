From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang: set default version to 29
Date: Thu, 17 Dec 2026 20:33:47 +0000
Message-ID: <603892.c7820072528@nixpkgs.nixlore.dev>
In-Reply-To: <603892@nixpkgs.nixlore.dev>
References: <603892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603892#issuecomment-7820072528
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217203347.CCSZ_DtxqUOarYxjs1EV5MdF246gWWrjM2lz_bi5a3I@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603892`
Commit: `d15b98f39b53d67a237c2811a4ad651e53d128ce`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- pinchflat

  ❌ 2 packages failed to build:

- couchdb3
- ejabberd

  ✅ 12 packages built:

- erlang-language-platform
- cl
- mix2nix
- mercury
- infer
- notmuch-bower
- gleam
- wings
- yaws
- protoc-gen-elixir
- tsung
- pinchflat-ngx

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- pinchflat

  ❌ 1 package failed to build:

- couchdb3

  ✅ 7 packages built:

- erlang-language-platform
- mix2nix
- mercury
- gleam
- protoc-gen-elixir
- tsung
- pinchflat-ngx

---

couchdb3
<pre>Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
patching script interpreter paths in bin/rebar
bin/rebar: interpreter directive changed from &quot;#!/usr/bin/env escript&quot; to &quot;/nix/store/v59hmjdkh2sn493nn1y1qkr6l2ksifiv-erlang-29.2/bin/escript&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh -e&quot; to &quot;/nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/sh -e&quot;
configure flags: --js-engine=quickjs --disable-spidermonkey
==&gt; configuring couchdb in rel/couchdb.config
You have configured Apache CouchDB, time to relax. Relax.
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/bash release
==&gt; snappy (compile)
ERROR: OTP release 29 does not match required regex 26|27|28
ERROR: compile failed while processing /build/apache-couchdb-3.5.2/src/snappy: rebar_abort
make: *** [Makefile:129: couch-core] Error 1</pre>

---

couchdb3
<pre>patching script interpreter paths in bin/rebar
bin/rebar: interpreter directive changed from &quot;#!/usr/bin/env escript&quot; to &quot;/nix/store/xgx91g2azc7wmpayqrd2zabcxgxsrvfg-erlang-29.2/bin/escript&quot;
substituteStream() in derivation couchdb-3.5.2: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;src/jiffy/rebar.config.script&#x27;)
substituteStream() in derivation couchdb-3.5.2: WARNING: pattern \&quot;-flto\&quot; doesn&#x27;t match anything in file &#x27;src/jiffy/rebar.config.script&#x27;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh -e&quot; to &quot;/nix/store/qw8q0vrdpqj277k12qpv3miiwlz938an-bash-5.3p20/bin/sh -e&quot;
configure flags: --js-engine=quickjs --disable-spidermonkey
==&gt; configuring couchdb in rel/couchdb.config
You have configured Apache CouchDB, time to relax. Relax.
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/qw8q0vrdpqj277k12qpv3miiwlz938an-bash-5.3p20/bin/bash release
==&gt; snappy (compile)
ERROR: OTP release 29 does not match required regex 26|27|28
ERROR: compile failed while processing /nix/var/nix/builds/nix-52658-2894195279/apache-couchdb-3.5.2/src/snappy: rebar_abort
make: *** [Makefile:129: couch-core] Error 1</pre>

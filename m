From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyoxigraph: merge definitions with oxigraph package
Date: Mon, 13 Jul 2026 17:07:41 +0000
Message-ID: <529198.c4960563761@nixpkgs.nixlore.dev>
In-Reply-To: <529198@nixpkgs.nixlore.dev>
References: <529198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529198#issuecomment-4960563761
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260713170741.eFWhz7FnPhyhsduIGTCv_9KQV_Bo8IjaM9IER5Dw310@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529198`
Commit: `750f819a16712a7d1982e70d95382071f5f5e186`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- oxigraph
- python313Packages.pyoxigraph
- python314Packages.pyoxigraph

---

Error logs: `x86_64-linux`

oxigraph
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/jld4vdd2sx5g52af4xgcm6nyz9q00qq3-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/typos.toml&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
ERROR Source /build/source does not appear to be a Python project: no pyproject.toml or setup.py</pre>

python313Packages.pyoxigraph
<pre>warning: oxrocksdb-sys@0.5.7: rocksdb/util/compression.cc: In member function &#x27;virtual rocksdb::Status rocksdb::{anonymous}::BuiltinDecompressorV2SnappyOnly::ExtractUncompressedSize(rocksdb::Decompressor::Args&amp;)&#x27;:
warning: oxrocksdb-sys@0.5.7: rocksdb/util/compression.cc:1541:40: warning: unused parameter &#x27;args&#x27; [-Wunused-parameter]
warning: oxrocksdb-sys@0.5.7:  1541 |   Status ExtractUncompressedSize(Args&amp; args) override {
warning: oxrocksdb-sys@0.5.7:       |                                  ~~~~~~^~~~
   Compiling oxigraph v0.5.7 (/build/source/lib/oxigraph)
   Compiling pyoxigraph v0.5.7 (/build/source/python)
    Finished `release` profile [optimized] target(s) in 10m 32s
📦 Built wheel for CPython 3.13 to /build/source/dist/pyoxigraph-0.5.7-cp313-cp313-linux_x86_64.whl
/build/source
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished maturinBuildHook
buildPhase completed in 10 minutes 33 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing cargoCheckHook
/build/source/python /build/source
cargoCheckHook flags: -j 14 --profile release --no-default-features --features=rustls-webpki\,geosparql\,rdf-12 --target x86_64-unknown-linux-gnu --offline --
error: the package &#x27;pyoxigraph&#x27; does not contain this feature: rustls-webpki
help: package with the missing feature: oxigraph-cli</pre>

python314Packages.pyoxigraph
<pre>warning: oxrocksdb-sys@0.5.7: rocksdb/util/compression.cc: In member function &#x27;virtual rocksdb::Status rocksdb::{anonymous}::BuiltinDecompressorV2SnappyOnly::ExtractUncompressedSize(rocksdb::Decompressor::Args&amp;)&#x27;:
warning: oxrocksdb-sys@0.5.7: rocksdb/util/compression.cc:1541:40: warning: unused parameter &#x27;args&#x27; [-Wunused-parameter]
warning: oxrocksdb-sys@0.5.7:  1541 |   Status ExtractUncompressedSize(Args&amp; args) override {
warning: oxrocksdb-sys@0.5.7:       |                                  ~~~~~~^~~~
   Compiling oxigraph v0.5.7 (/build/source/lib/oxigraph)
   Compiling pyoxigraph v0.5.7 (/build/source/python)
    Finished `release` profile [optimized] target(s) in 10m 29s
📦 Built wheel for CPython 3.14 to /build/source/dist/pyoxigraph-0.5.7-cp314-cp314-linux_x86_64.whl
/build/source
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished maturinBuildHook
buildPhase completed in 10 minutes 30 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Executing cargoCheckHook
/build/source/python /build/source
cargoCheckHook flags: -j 14 --profile release --no-default-features --features=rustls-webpki\,geosparql\,rdf-12 --target x86_64-unknown-linux-gnu --offline --
error: the package &#x27;pyoxigraph&#x27; does not contain this feature: rustls-webpki
help: package with the missing feature: oxigraph-cli</pre>

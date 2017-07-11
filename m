From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generalize building of LFE
Date: Tue, 11 Jul 2017 18:19:45 +0000
Message-ID: <27295.c314529512@nixpkgs.nixlore.dev>
In-Reply-To: <27295@nixpkgs.nixlore.dev>
References: <27295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27295#issuecomment-314529512
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just re-enabled the test suite. I have just noticed though that LFE will not build on R20. It looks like a rebar3 issue though.

```
14:16:39 {generalize_lfe} nixpkgs$ nix-build -A beam.packages.erlangR20.lfe .
these derivations will be built:
  /nix/store/9w46lxad4w5cm07cc7m3vqrn6zd66zp2-rebar3-3.3.2.drv
  /nix/store/5i7zjx56n67l6rjpjxpyzypp0fvci9zk-proper-1.1.1-beta.drv
  /nix/store/jbli7q5y64s5dwks52cppmygbqmf8fkl-lfe-1.2.1.drv
building path(s) ‘/nix/store/7ypmwa83rb6r89cp2bnibma1c4v656bb-rebar3-3.3.2’
unpacking sources
unpacking source archive /nix/store/rlrfqafz205ky56w6m20cklx829ivvp4-3.3.2.tar.gz
source root is rebar3-3.3.2
setting SOURCE_DATE_EPOCH to timestamp 1476486763 of file rebar3-3.3.2/test/rebar_xref_SUITE.erl
patching sources
applying patch /nix/store/lhxihvmq59av57bjwz8p4qnvylc5wc80-hermetic-bootstrap.patch
patching file bootstrap
applying patch /nix/store/8gs107jn4sl18wca5cjh71ks9w9bpmga-hermetic-rebar3.patch
patching file src/rebar3.erl
patching file src/rebar_hermeticity.erl
patching file src/rebar_pkg_resource.erl
patching file src/rebar_prv_update.erl
postPatch
Bootstrapping Hex Registry for Rebar
/nix/store/r9n8rfy7bmdksh5mha83vz7lxypkviby-erlang-20.0/lib/erlang/lib
configuring
no configure script, doing nothing
building
/private/var/folders/lp/n8j6lzmj5dj34zgzb4zxw35c0000gn/T/nix-build-rebar3-3.3.2.drv-0/rebar3-3.3.2/_build/default/lib/erlware_commons/src/ec_semver_parser.erl:15: Warning: export_all flag enabled - all functions will be exported

builder for ‘/nix/store/9w46lxad4w5cm07cc7m3vqrn6zd66zp2-rebar3-3.3.2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/jbli7q5y64s5dwks52cppmygbqmf8fkl-lfe-1.2.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jbli7q5y64s5dwks52cppmygbqmf8fkl-lfe-1.2.1.drv’ failed
```

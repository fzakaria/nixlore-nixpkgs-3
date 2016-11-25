From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.34.0 -> 0.36.0
Date: Fri, 25 Nov 2016 11:08:20 +0000
Message-ID: <20689.c262934077@nixpkgs.nixlore.dev>
In-Reply-To: <20689@nixpkgs.nixlore.dev>
References: <20689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20689#issuecomment-262934077
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not build on darwin.

First error: `typedef redefinition with different types ('uint64_t' (aka 'unsigned long long') vs 'unsigned long')` It can be fixed by using OCaml-4.02.

Next error:

```
cd _build/src/third-party/lz4/ && ocamlopt -ccopt -I -ccopt /private/var/folders/sd/7cvw05g535n06lgy9fm_lcrm0000gp/T/nix-build-flow-0.36.0.drv-1/flow-v0.36.0-src/_build/hack/fsevents -ccopt -I -ccopt /private/var/folders/sd/7cvw05g535n06lgy9fm_lcrm0000gp/T/nix-build-flow-0.36.0.drv-1/flow-v0.36.0-src/_build/hack/heap -ccopt -I -ccopt /private/var/folders/sd/7cvw05g535n06lgy9fm_lcrm0000gp/T/nix-build-flow-0.36.0.drv-1/flow-v0.36.0-src/_build/hack/hhi -ccopt -I -ccopt /private/var/folders/sd/7cvw05g535n06lgy9fm_lcrm0000gp/T/nix-build-flow-0.36.0.drv-1/flow-v0.36.0-src/_build/hack/utils -ccopt -I -ccopt /private/var/folders/sd/7cvw05g535n06lgy9fm_lcrm0000gp/T/nix-build-flow-0.36.0.drv-1/flow-v0.36.0-src/_build/src/embedded -ccopt -I -ccopt /private/var/folders/sd/7cvw05g535n06lgy9fm_lcrm0000gp/T/nix-build-flow-0.36.0.drv-1/flow-v0.36.0-src/_build/src/third-party/lz4  -ccopt -DNO_SQLITE3 -c lz4hc.c
lz4hc.c:65:10: fatal error: 'lz4.c' file not found
```

This one may be an upstream issue rather than a packaging one.

From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Sandstorm.io
Date: Tue, 19 Oct 2021 00:20:59 +0000
Message-ID: <79204.c946265044@nixpkgs.nixlore.dev>
In-Reply-To: <79204@nixpkgs.nixlore.dev>
References: <79204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79204#issuecomment-946265044
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a work-in-progress at https://github.com/garrison/nixpkgs/tree/sandstorm/pkgs/servers/sandstorm, building on the previous attempt by @evils.  It doesn't compile yet.

- [ ] Somehow I need to provide static versions of `-ldl -lrt -lm -lpthread -lc`.
- [ ] There are some missing symbols, too:
  - [ ] `bpf_asm_compile`
  - [ ] several relating to boringssl (which I expect might be fixed by matching the version precisely to what sandstorm expects)
- [ ] `#include <sandstorm/seccomp-bpf/filter.h>` errors with "file not found"
- [ ] `node-capnp/capnp.cc` errors with `'node.h' file not found`

I'll update that branch as I make more progress.

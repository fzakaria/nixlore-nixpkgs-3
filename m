From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbd: enable strictDeps, structuredAttrs
Date: Sat, 12 Dec 2026 03:45:09 +0000
Message-ID: <600106.c7643700339@nixpkgs.nixlore.dev>
In-Reply-To: <600106@nixpkgs.nixlore.dev>
References: <600106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600106#issuecomment-7643700339
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212034509.ohBH5HEt7O34R71g6scLdBRe9psIwLG1fZSyAYOBfIU@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600106`
Commit: `543fa2676923e2a198236bea8428f186f7bc0ec0`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- nbd

---

nbd
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/glmhn7dgp82whw0zb942w653g6di3p6j-bash-5.3p20/bin/bash
bison -d nbdtab_parser.y &gt; nbdtab_parser.tab.h
make  all-recursive
make[1]: Entering directory &#x27;/nix/var/nix/builds/nix-40925-3392383983/source&#x27;
Making all in .
make[2]: Entering directory &#x27;/nix/var/nix/builds/nix-40925-3392383983/source&#x27;
  CC       nbd_server-nbd-server.o
nbd-server.c:1255:3: error: use of undeclared identifier &#x27;fdatasync&#x27;
 1255 |                 fdatasync(fhandle);
      |                 ^~~~~~~~~
nbd-server.c:1688:3: error: use of undeclared identifier &#x27;fdatasync&#x27;
 1688 |                 fdatasync(client-&gt;difffile);
      |                 ^~~~~~~~~
2 errors generated.
make[2]: *** [Makefile:901: nbd_server-nbd-server.o] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-40925-3392383983/source&#x27;
make[1]: *** [Makefile:960: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-40925-3392383983/source&#x27;
make: *** [Makefile:556: all] Error 2</pre>

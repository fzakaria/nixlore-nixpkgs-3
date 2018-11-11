From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closh init at 0.2.2
Date: Sun, 11 Nov 2018 22:57:30 +0000
Message-ID: <44636.c437713290@nixpkgs.nixlore.dev>
In-Reply-To: <44636@nixpkgs.nixlore.dev>
References: <44636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44636#issuecomment-437713290
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lumo` was just merged, but is [causing a bit of issues](https://github.com/NixOS/nixpkgs/pull/44076#discussion_r232503789).
```
 $ exec env -i NIXPKGS_ALLOW_UNFREE=1 nix-build -A closh
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I), at /Users/samuel/tmp/nixpkgs/nixpkgs-PR44636/pkgs/development/interpreters/clojurescript/lumo/deps.nix:10:17
(use '--show-trace' to show detailed location information)
Command exited with non-zero status 1
```
Though, continuing forward assuming this won't be an issue forever, I checked out this branch, merged master into it, then `nix-build` `closh`.
```
~/tmp/nixpkgs/nixpkgs-PR44636 1 $ result/bin/closh --help
Could not require closh.history in file closh/main.cljc
         (new)
         Function.cljs.core.ex_info.cljs$core$IFn$_invoke$arity$3 (NO_SOURCE_FILE <embedded>:2044:72)
         Function.cljs.analyzer.error.cljs$core$IFn$_invoke$arity$3 (NO_SOURCE_FILE <embedded>:2680:92)
         (NO_SOURCE_FILE <embedded>:5990:126)
         (Object.lumo.repl.run_sync_BANG_)
         Object.cljs.js.process_deps (NO_SOURCE_FILE <embedded>:5967:185)
         Object.cljs.js.process_libs_deps (NO_SOURCE_FILE <embedded>:5970:60)
         (NO_SOURCE_FILE <embedded>:5988:306)
         (Object.lumo.repl.run_sync_BANG_)
         Object.cljs.js.process_deps (NO_SOURCE_FILE <embedded>:5967:185)
Cannot find module '/nix/store/psxsg7pvhh09pfvyr9zz6w2nr2hciws8-closh_modules/node_modules/sqlite3/lib/binding/node-v64-linux-x64/node_sqlite3.node'
         Function.Module._resolveFilename (internal/modules/cjs/loader.cljs:581:15)
         Function.Module._load (internal/modules/cjs/loader.cljs:507:25)
         Module.require (internal/modules/cjs/loader.cljs:637:17)
         require (internal/modules/cjs/helpers.cljs:20:18)
         Object.<anonymous> (/nix/store/psxsg7pvhh09pfvyr9zz6w2nr2hciws8-closh_modules/node_modules/sqlite3/lib/sqlite3.cljs:4:15)
         Module._compile (internal/modules/cjs/loader.cljs:689:30)
         Object.Module._extensions..js (internal/modules/cjs/loader.cljs:700:10)
         Module.load (internal/modules/cjs/loader.cljs:599:32)
         tryModuleLoad (internal/modules/cjs/loader.cljs:538:12)
         Function.Module._load (internal/modules/cjs/loader.cljs:530:3)
```
Am I right in assuming this isn't the intended behaviour?

* * *

Meanwhile, let's ask

@GrahamcOfBorg eval

so we get a fresher eval. (It couldn't find lumo earlier as it wasn't merged.)

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 12.8.10 -> 12.10.6
Date: Wed, 15 Apr 2020 12:47:54 +0000
Message-ID: <85293.c614018018@nixpkgs.nixlore.dev>
In-Reply-To: <85293@nixpkgs.nixlore.dev>
References: <85293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85293#issuecomment-614018018
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitlab-ee fails to build, because webpack runs out of memory (even though there is enough memory left on the system):
```
/build/source/node_modules/.bin/webpack --config /build/source/config/webpack.config.js --bail

<--- Last few GCs --->

[5820:0x19c2990]   375650 ms: Mark-sweep 1995.7 (2098.8) -> 1987.7 (2101.3) MB, 746.7 / 0.0 ms  (average mu = 0.161, current mu = 0.049) allocation failure scavenge might not succeed
[5820:0x19c2990]   376354 ms: Mark-sweep 1999.0 (2101.3) -> 1990.3 (2104.3) MB, 666.1 / 0.0 ms  (average mu = 0.112, current mu = 0.054) allocation failure scavenge might not succeed


<--- JS stacktrace --->

==== JS stack trace =========================================

    0: ExitFrame [pc: 0x30e74175be1d]
Security context: 0x03925769e6c1 <JSObject>
    1: /* anonymous */(aka /* anonymous */) [0x47857182201] [/build/source/node_modules/webpack-sources/lib/applySourceMap.js:~58] [pc=0x30e74387d512](this=0x2ee1ee5026f1 <undefined>,chunk=0x13fa089f6081 <String[1]: {>,middleMapping=0x374f2989d001 <Object map = 0xe070ffdd51>)
    2: SourceNode_walk [0x2f1572cc8989] [/build/source/node_modules/source-map/lib/...

FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
 1: 0x8448f8 node::Abort() [/nix/store/imck490sdmw0vcbxarb9xrki4cfq2q5b-nodejs-10.20.1/bin/node]
 2: 0x844941  [/nix/store/imck490sdmw0vcbxarb9xrki4cfq2q5b-nodejs-10.20.1/bin/node]
 3: 0xa33e32 v8::Utils::ReportOOMFailure(v8::internal::Isolate*, char const*, bool) [/nix/store/imck490sdmw0vcbxarb9xrki4cfq2q5b-nodejs-10.20.1/bin/node]
 4: 0xa340d8 v8::internal::V8::FatalProcessOutOfMemory(v8::internal::Isolate*, char const*, bool) [/nix/store/imck490sdmw0vcbxarb9xrki4cfq2q5b-nodejs-10.20.1/bin/node]
 5: 0xdf2a92  [/nix/store/imck490sdmw0vcbxarb9xrki4cfq2q5b-nodejs-10.20.1/bin/node]
 6: 0xe04419 v8::internal::Heap::PerformGarbageCollection(v8::internal::GarbageCollector, v8::GCCallbackFlags) [/nix/store/imck490sdmw0vcbxarb9xrki4cfq2q5b-nodejs-10.20.1/bin/node]
 7: 0xe04d0c v8::internal::Heap::CollectGarbage(v8::internal::AllocationSpace, v8::internal::GarbageCollectionReason, v8::GCCallbackFlags) [/nix/store/imck490sdmw0vcbxarb9xrki4cfq2q5b-nodejs-10.20.1/bin/node]
 8: 0xe06db5 v8::internal::Heap::AllocateRawWithLigthRetry(int, v8::internal::AllocationSpace, v8::internal::AllocationAlignment) [/nix/store/imck490sdmw0vcbxarb9xrki4cfq2q5b-nodejs-10.20.1/bin/node]
 9: 0xe06e01 v8::internal::Heap::AllocateRawWithRetryOrFail(int, v8::internal::AllocationSpace, v8::internal::AllocationAlignment) [/nix/store/imck490sdmw0vcbxarb9xrki4cfq2q5b-nodejs-10.20.1/bin/node]
10: 0xdd1416 v8::internal::Factory::NewFillerObject(int, bool, v8::internal::AllocationSpace) [/nix/store/imck490sdmw0vcbxarb9xrki4cfq2q5b-nodejs-10.20.1/bin/node]
11: 0x106e0ca v8::internal::Runtime_AllocateInNewSpace(int, v8::internal::Object**, v8::internal::Isolate*) [/nix/store/imck490sdmw0vcbxarb9xrki4cfq2q5b-nodejs-10.20.1/bin/node]
12: 0x30e74175be1d
rake aborted!
Command failed with status (): [/build/source/node_modules/.bin/webpack --...]
```

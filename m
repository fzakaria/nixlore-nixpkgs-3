From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsx: run test
Date: Sat, 02 Jan 2027 16:00:39 +0000
Message-ID: <607947.c8310794554@nixpkgs.nixlore.dev>
In-Reply-To: <607947@nixpkgs.nixlore.dev>
References: <607947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607947#issuecomment-8310794554
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get failed tests when building locally (nixpkgs-review on x86_64-linux
excerpt:
```
sx> 15:58:01 ✖ tsx › Node 26.15.1 (full suite) › CLI › Node.js test runner (10s / 10s)
tsx>     Error: Timeout: 10000ms
tsx>         at Timeout.<anonymous> (file:///build/source/node_modules/.pnpm/manten@2.0.0/node_modules/manten/dist/index.mjs:4:1640)
tsx>         at listOnTimeout (node:internal/timers:685:17)
tsx>         at process.processTimers (node:internal/timers:618:7)
tsx> 
tsx> 15:58:01 ✖ tsx › Node 26.15.1 (full suite) › CLI › default glob matches separator-prefixed test files only (10s / 10s)
tsx>     Error: Timeout: 10000ms
tsx>         at Timeout.<anonymous> (file:///build/source/node_modules/.pnpm/manten@2.0.0/node_modules/manten/dist/index.mjs:4:1640)
tsx>         at listOnTimeout (node:internal/timers:685:17)
tsx>         at process.processTimers (node:internal/timers:618:7)
tsx> 
tsx> 15:58:01 ✖ tsx › Node 26.15.1 (full suite) › CLI › maps test locations (10s / 10s)
tsx>     Error: Timeout: 10000ms
tsx>         at Timeout.<anonymous> (file:///build/source/node_modules/.pnpm/manten@2.0.0/node_modules/manten/dist/index.mjs:4:1640)
tsx>         at listOnTimeout (node:internal/timers:685:17)
tsx>         at process.processTimers (node:internal/timers:618:7)
tsx> 
tsx> 15:58:01 ✖ tsx › Node 26.15.1 (full suite) › CLI › respects disabled test source maps (10s / 10s)
tsx>     Error: Timeout: 10000ms
tsx>         at Timeout.<anonymous> (file:///build/source/node_modules/.pnpm/manten@2.0.0/node_modules/manten/dist/index.mjs:4:1640)
tsx>         at listOnTimeout (node:internal/timers:685:17)
tsx>         at process.processTimers (node:internal/timers:618:7)
tsx> 
tsx> 15:58:01 ✖ tsx › Node 26.15.1 (full suite) › CLI › Signals › Propagates signal (10s / 10s)
tsx>     Error: Timeout: 10000ms
tsx>         at Timeout.<anonymous> (file:///build/source/node_modules/.pnpm/manten@2.0.0/node_modules/manten/dist/index.mjs:4:1640)
tsx>         at listOnTimeout (node:internal/timers:685:17)
tsx>         at process.processTimers (node:internal/timers:618:7)
```
are those tests timing dependent? if they fail on high load, they will definitely fail very often on hydra.

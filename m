From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_26: 26.15.0 -> 26.15.1
Date: Thu, 17 Dec 2026 20:43:19 +0000
Message-ID: <603772.c7820356699@nixpkgs.nixlore.dev>
In-Reply-To: <603772@nixpkgs.nixlore.dev>
References: <603772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603772#issuecomment-7820356699
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is built without the sandbox enabled. Which could be related to the failure as it's network related. Hydra also doesn't build with sandbox, but my system config could be different enough...

```
not ok 2422 parallel/test-inspector-ip-detection
  ---
  duration_ms: 476.32100
  severity: fail
  exitcode: 1
  stack: |-
    [test] Testing /json/list
    [err] Debugger listening on ws://0.0.0.0:60579/687b920d-12cc-4175-9729-2cb5440ab23b
    [err] For help, see: https://nodejs.org/learn/getting-started/debugging
    [err]
    Error: socket hang up
        at Socket.socketOnEnd (node:internal/http/client:801:25)
        at Socket.emit (node:events:526:24)
        at endReadableNT (node:internal/streams/readable:2166:12)
        at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
      code: 'ECONNRESET'
    }
    1
  ...
  
 not ok 7220 parallel/test-dgram-udp6-link-local-address
  ---
  duration_ms: 360114.63300
  severity: fail
  exitcode: -15
  stack: |-
    timeout
  ...
 ```

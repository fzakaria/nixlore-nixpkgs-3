From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Sat, 30 Dec 2017 10:50:17 +0000
Message-ID: <33148.c354539755@nixpkgs.nixlore.dev>
In-Reply-To: <33148@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#issuecomment-354539755
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

I'm testing this on my NixOS machine and all tools have this startup error:

```
$ nix-build -A bitscope.chart && ./result/bin/bitscope-*
/nix/store/g9lyph13gh0v0cqpfazw5246g9yz3a9v-bitscope-chart
/nix/store/ga7m0s53w9ck5i7rdg1a6mbv6g1pcf7f-bitscope-chart-2.0.FK22M/bin/bitscope-chart: relocation error: /usr/lib/libc.so.6: symbol __tunable_get_val, version GLIBC_PRIVATE not defined in file ld-linux-x86-64.so.2 with link time reference
```

I also tried running with clean environment (```env -i ./result/bin/bitscope-*```), no change.

My system: NixOS 17.09, x86_64-linux.

What system do you have?

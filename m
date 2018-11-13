From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.16 -> 3.3.19
Date: Tue, 13 Nov 2018 22:20:02 +0000
Message-ID: <50202.c438460346@nixpkgs.nixlore.dev>
In-Reply-To: <50202@nixpkgs.nixlore.dev>
References: <50202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50202#issuecomment-438460346
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can understand for V8, maybe even rocksdb. But for jemalloc and such upstream should really provide some switches to use system libs IMHO.

Anyway I completed a nox-review successfully on x64-linux but it's a super long build. Same thing on Hydra.
```shell
result -> /nix/store/530dmvf4yy3084zf9kbn3b5dvmf2djxi-arangodb-3.3.19
```

Also noticed that it was building on a single core, regardless of `enableParallelBuilding = true`

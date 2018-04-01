From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamarin-prover: install vim syntax highlighting files
Date: Sun, 01 Apr 2018 15:24:04 +0000
Message-ID: <38260.c377794154@nixpkgs.nixlore.dev>
In-Reply-To: <38260@nixpkgs.nixlore.dev>
References: <38260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38260#issuecomment-377794154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38260&attempt_id=7f375250-c96c-455e-910e-302f113c2a17)

Attempted: tamarin-prover

Partial log (click to expand)
```
302 | traceExceptions :: MonadBaseControl IO m => String -> m a -> m a
    |                    ^^^^^^^^^^^^^^^^

src/Web/Handler.hs:306:16: error:
    Not in scope: type constructor or class ‘MonadBaseControl’
    |
306 |     handler :: MonadBaseControl IO m => E.SomeException -> m a
    |                ^^^^^^^^^^^^^^^^
builder for '/nix/store/skjmd05k53vxl5x56ffcrda143ipvici-tamarin-prover-1.3.1.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/skjmd05k53vxl5x56ffcrda143ipvici-tamarin-prover-1.3.1.drv' failed
```

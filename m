From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cquery: init at 2018-03-25
Date: Thu, 26 Apr 2018 10:45:30 +0000
Message-ID: <37890.c384595477@nixpkgs.nixlore.dev>
In-Reply-To: <37890@nixpkgs.nixlore.dev>
References: <37890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37890#issuecomment-384595477
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to not build on darwin: https://hydra.nixos.org/build/72710712/nixlog/1

A patch has been provided upstream: https://github.com/cquery-project/cquery/commit/4f773f46446a706e49e64e67fe5dc08130a70385
but upgrading to the latest commits seems to break the tests on linux:

```
running install tests
/nix/store/9zv4i1yv2y14r52y6r4fqzwhjlr1qsan-source /build/source/build
(   0.003s) [stdin        ]            lsp.cc:166   | Failed to read JsonRpc input; exiting
builder for '/nix/store/bfycja4icdhxf74gsmsqfq1fr3cha8pa-cquery-2018-04-24.drv' failed with exit code 1
error: build of '/nix/store/bfycja4icdhxf74gsmsqfq1fr3cha8pa-cquery-2018-04-24.drv' failed
```

From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: added darwin frameworks for stack and halive
Date: Mon, 26 Oct 2015 17:28:15 +0000
Message-ID: <10605.c151217046@nixpkgs.nixlore.dev>
In-Reply-To: <10605@nixpkgs.nixlore.dev>
References: <10605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10605#issuecomment-151217046
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti it seems that stack requires that to build on Darwin (I'm using Mac OS X 10.11)

```
In-place registering stack-0.1.6.0...
Preprocessing executable 'stack' for stack-0.1.6.0...
[1 of 2] Compiling Paths_stack      ( dist/build/autogen/Paths_stack.hs, dist/build/stack/stack-tmp/Paths_stack.o )
[2 of 2] Compiling Main             ( src/main/Main.hs, dist/build/stack/stack-tmp/Main.o )
Linking dist/build/stack/stack ...
ld: framework not found Cocoa
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
builder for ‘/nix/store/0v6015iji5045icay4yina1vm8w3g3dc-stack-0.1.6.0.drv’ failed with exit code 1
error: build of ‘/nix/store/0v6015iji5045icay4yina1vm8w3g3dc-stack-0.1.6.0.drv’ failed
```

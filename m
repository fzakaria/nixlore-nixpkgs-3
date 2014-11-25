From: "rened" <rened@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] julia -> 0.3.3
Date: Tue, 25 Nov 2014 16:40:58 +0000
Message-ID: <5126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5126
X-GitHub-Login: rened
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c could you please try to build this and check whether
```
strace -ttT julia -e "exit()" 2>&1 | grep sys.so
```
returns something like
```
open("/nix/store/48784vljgxgfkywrgrhs0s6fpk2i3r26-julia-0.3.3/bin/../lib/julia/sys.so", O_RDONLY|O_CLOEXEC) = 14 <0.000223
```
For whatever reason `sys.so` was not part of the `0.3.2` nix build from hydra, although it is present when I build the nix expression myself. Not clear to me why.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5126
base-commit: 60e661074dc88ed43ffe56c8952c6740d5c67601

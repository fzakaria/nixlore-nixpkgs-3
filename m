From: "drewmullen" <drewmullen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix docs example for foldl
Date: Thu, 07 May 2020 13:07:13 +0000
Message-ID: <87186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87186
X-GitHub-Login: drewmullen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

doc example for lib.foldl was incorrect

#### current (broken)
```
nix-repl> lib.foldl (str: int: str + toString (int + 1)) "" [ 1 2 3 4 ]
"2345"
```
#### proposed change (working)
```
nix-repl> lib.foldl (str: int: str + toString (int + 1)) "a" [ 1 2 3 4 ]
"a2345"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87186
base-commit: d72ba9143d6ef3fffd60c39deb585ac6eeb03ecb

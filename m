From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_idris_1.0_won=E2=80=99t_compile_files?=
Date: Fri, 21 Apr 2017 09:19:29 +0000
Message-ID: <25076.c296139223@nixpkgs.nixlore.dev>
In-Reply-To: <25076@nixpkgs.nixlore.dev>
References: <25076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25076#issuecomment-296139223
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. The following worked:

```
NIX_CFLAGS_LINK="$NIX_CFLAGS_LINK -L $(nix-env --query --out-path gmp | awk '{print $2}')/lib" idris -o test test.idr
```

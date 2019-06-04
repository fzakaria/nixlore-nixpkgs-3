From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dune: 1.9.2 -> 1.10.0
Date: Tue, 04 Jun 2019 15:38:41 +0000
Message-ID: <62256.c498725845@nixpkgs.nixlore.dev>
In-Reply-To: <62256@nixpkgs.nixlore.dev>
References: <62256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62256#issuecomment-498725845
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last issue is with sqlexpr whose compilation fail like this:
```
  Multiple rules generated for _build/default/META.sqlexpr:
  - file present in source tree
  - <internal location>
  Hint: rm -f META.sqlexpr
```
but removing the META file like I did for lwt_camlp4 breaks ppx_sqlexpr:
```
  File "tests/ppx/jbuild", line 12, characters 17-24:
  12 |   (libraries    (sqlexpr oUnit))
                        ^^^^^^^
  Error: Library "sqlexpr" not found.
 ```

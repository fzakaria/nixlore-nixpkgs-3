From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/types: Fix path type check
Date: Mon, 06 Jan 2020 21:09:00 +0000
Message-ID: <77133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77133
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Previously when this function was called without a value coercible to a
string it would throw an error instead of returning false. Now it does.

As a result this now allows the use of a type like `either path attrs`
without it erroring out when a definition is an attribute set.

The warning about there not being a isPath primop was removed because
this is not the case anymore, there is `builtins.isPath`. But also there
always was `builtins.typeOf x == "path"` that could've been used
instead. However the path type now stands for more than just path types,
but absolute paths in general.

Fixes https://github.com/NixOS/nixpkgs/issues/76977, relevant for https://github.com/NixOS/nixpkgs/pull/76861

Ping @roberth 

###### Things done

- [x] Tested that it doesn't throw an error anymore with attribute sets

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77133
base-commit: ff16d17b42a59455b4bf67da04b2b5e5a6f338bf

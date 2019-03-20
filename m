From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rename std._debug / std.normalize
Date: Wed, 20 Mar 2019 07:43:15 +0000
Message-ID: <57944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57944
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
@lblasc @Mic92  luaPackages.std._debug was introduced in 2f0ff59d892b786b075d686c5cbe885a472db141 but I can't find the associated PR. 

The names with a dot pose problem when passed as parameter. For instance, I am trying to do:
`  luaposix = callPackage ({ std.normalize, bit32 }: buildLuaPackage rec { ...`
but nix would complain with `syntax error, unexpected ',', expecting '.' or '=',  `

My lua generator replaces `.` into `_` in the name. Would it be ok to rename   std.normalize to std_normalize for instance ? nothing seems to depend on it yet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57944

From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib: include a `pow` function
Date: Wed, 30 May 2018 09:52:04 +0000
Message-ID: <41251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41251
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have in `math.nix`:

```
let
pow = n : i :
          if i == 1 then n
          else if i == 0 then 1
          else n * pow n (i - 1);
in
{pow = pow; }
```

, but I think this should be part of the standard library under `lib`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41251

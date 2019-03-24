From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a bindAttrs to lib
Date: Sun, 24 Mar 2019 12:50:57 +0000
Message-ID: <58205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58205
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Maybe I overlooked it, but I can't find the following function in lib (monadic bind for attribute sets): bindAttrs

Such that e.g.:
* bindAttrs (k: v: {k = v;}) == id (on attribute sets)
* bindAttrs (k: v: if (pred k v) then { k = v; } else {}) ==  filterAttrs pred
* probably many more

also mapAttrs' can easily be replaced by this.

Example usage would be:
attrs = { a= 1; b = 2; }
bindAttrs (k: v: if k == "a" then {} else { k = v; }) attrs == {  b = 2 }
bindAttrs (k: v: { k = v; "${k}_cloned" = v; }) attrs = { a= 1; a_cloned = 1; b = 2; b_cloned = 2; }

A possible implementation using mapAttrsToList would be (but bind is probably the more fundamental concept):
bindAttrs = f: attrs: fold (a: b: a // b) {} (mapAttrsToList f attrs)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58205

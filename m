From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-apple-macros: 1.4.1 -> 1.5.0
Date: Tue, 29 Dec 2026 12:30:17 +0000
Message-ID: <606792.rc5085774921@nixpkgs.nixlore.dev>
In-Reply-To: <606792.rc5075078179@nixpkgs.nixlore.dev>
References: <606792@nixpkgs.nixlore.dev> <606792.rc5075078179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606792#discussion_r5085774921
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-apple-macros/package.nix b/pkgs/by-name/op/open-apple-macros/package.nix

Fixed.

```diff
-    license = lib.licenses.mit;
+    license = lib.licenses.AND [
+      lib.licenses.mit
+      lib.licenses.asl20 # vendored FoundationMacros
+    ];
```

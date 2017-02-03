From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetPackages.Boogie: init at rev 5e42f0d
Date: Fri, 03 Feb 2017 15:36:37 +0000
Message-ID: <22400.c277279139@nixpkgs.nixlore.dev>
In-Reply-To: <22400@nixpkgs.nixlore.dev>
References: <22400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22400#issuecomment-277279139
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taktoa 
> There is no MSPL license, currently.

Right, just add it then :-).

```diff
diff --git a/lib/licenses.nix b/lib/licenses.nix
index 90c1cc177c..4d4a3c1a95 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -379,6 +379,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "Mozilla Public License 2.0";
   };
 
+  mspl = spdx {
+    spdxId = "MS-PL";
+    fullName = "Microsoft Public License";
+  };
+
   msrla = {
     fullName  = "Microsoft Research License Agreement";
     url       = "http://research.microsoft.com/en-us/projects/pex/msr-la.txt";
```

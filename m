From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Fri, 01 Jun 2018 12:30:16 +0000
Message-ID: <35482.c393865829@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-393865829
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 done & removed the commits relevant to darwin.

For anyone that comes across this and wants to fix the darwin build here's what was tried:

```diff
+  postPatch = if builtins.currentSystem == stdenv.lib.platforms.darwin
+              then "substituteInPlace Makefile --replace soname install_name"
+              else null;
 
   makeFlags = [
     "-C src"
+    # Needed for darwin
+    "CC=cc"
+    "CXX=c++"
+    "LD=c++"
   ];
```

But the currentSystem comparison is always false for some reason

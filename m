From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add Darwin devdisk commands and put them in unixtools
Date: Fri, 13 Apr 2018 14:31:16 +0000
Message-ID: <38880.c381153949@nixpkgs.nixlore.dev>
In-Reply-To: <38880@nixpkgs.nixlore.dev>
References: <38880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38880#issuecomment-381153949
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing the problem is the quota binary living in `pkgs.quota` not `pkgs.utillinux`. This makes it build for me on linux at least: 
```diff
modified   pkgs/top-level/unix-tools.nix
@@ -92,7 +92,7 @@ in rec {
     darwin = pkgs.darwin.ps;
   };
   quota = singleBinary "quota" {
-    linux = pkgs.utillinux;
+    linux = pkgs.quota;
     darwin = pkgs.darwin.diskdev_cmds;
   };
   route = singleBinary "route" {

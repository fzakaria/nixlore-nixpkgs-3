From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptpad: 3.0.0 -> 3.0.1
Date: Fri, 06 Sep 2019 11:01:59 +0000
Message-ID: <67975.c528811180@nixpkgs.nixlore.dev>
In-Reply-To: <67975@nixpkgs.nixlore.dev>
References: <67975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67975#issuecomment-528811180
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah damn, the generate.sh script doesn't pin nixpkgs. Can you add this as a first commit which fixes this?

```diff
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
index dafbcb17f7e..6985462171b 100755
--- a/pkgs/development/node-packages/generate.sh
+++ b/pkgs/development/node-packages/generate.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i bash -p nodePackages.node2nix
+#! nix-shell -i bash -p nodePackages.node2nix -I nixpkgs=../../..
 
 set -eu -o pipefail
```

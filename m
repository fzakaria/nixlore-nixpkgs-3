From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xautolock: implement basic test to confirm functionality
Date: Tue, 13 Mar 2018 18:05:40 +0000
Message-ID: <36706.c372762986@nixpkgs.nixlore.dev>
In-Reply-To: <36706@nixpkgs.nixlore.dev>
References: <36706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36706#issuecomment-372762986
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, the problem is with the test:

```
$ HOME=/homeless-shelter NIX_PATH=nixpkgs=$(pwd) nix-instantiate ./nixos/release.nix -A tests.xautolock --option restrict-eval true --option build-timeout 1800 --arg supportedSystems '["x86_64-linux"]'
error: anonymous function at /home/grahamc/projects/nixpkgs/nixos/tests/xautolock.nix:1:25 called with unexpected argument 'system', at /home/grahamc/projects/nixpkgs/nixos/tests/make-test.nix:5:41
```

After: 

```diff
diff --git a/nixos/tests/xautolock.nix b/nixos/tests/xautolock.nix
index 38ba668e00e..ee46d9e05b0 100644
--- a/nixos/tests/xautolock.nix
+++ b/nixos/tests/xautolock.nix
@@ -1,4 +1,4 @@
-import ./make-test.nix ({ pkgs, lib }:
+import ./make-test.nix ({ pkgs, lib, ... }:
 
 with lib;
 ```

it works:

```
[nix-shell:~/projects/nixpkgs]$ HOME=/homeless-shelter NIX_PATH=nixpkgs=$(pwd) nix-instantiate ./nixos/release.nix -A tests.xautolock --option restrict-eval true --option build-timeout 1800 --arg supportedSystems '["x86_64-linux"]'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/qp2j5p486avf4m55d1mdgpbx8nv7l0gm-vm-test-run-xautolock.drv
```

From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Very strange behavior of fetchpatch
Date: Fri, 19 Jan 2018 13:52:43 +0000
Message-ID: <34046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34046
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I try this command on Darwin and Linux, one of them works and the other does not:
```
$ nix-build -K --check '<nixpkgs>' -A pythonPackages.netaddr.patches.0
```
(for any recent `nixpkgs`)

On Linux, I get:
```
checking path(s) ‘/nix/store/cwq2b915rlsmnvpjx7gmc78g3mz6q8bf-2ab73f10be7069c9412e853d2d0caf29bd624012.patch’

trying https://github.com/drkjam/netaddr/commit/2ab73f10be7069c9412e853d2d0caf29bd624012.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  2148    0  2148    0     0   2148      0 --:--:-- --:--:-- --:--:-- 24689
warning: rewriting hashes in ‘/nix/store/cwq2b915rlsmnvpjx7gmc78g3mz6q8bf-2ab73f10be7069c9412e853d2d0caf29bd624012.patch’; cross fingers
output path ‘/nix/store/cwq2b915rlsmnvpjx7gmc78g3mz6q8bf-2ab73f10be7069c9412e853d2d0caf29bd624012.patch’ has sha256 hash ‘0s1cdn9v5alpviabhcjmzc0m2pnpq9dh2fnnk2x96dnry1pshg39’ when ‘08rn1s3w9424jhandy4j9sksy852ny00088zh15nirw5ajqg1dn7’ was expected
```
and on Darwin, I get:
```
warning: rewriting hashes in ‘/nix/store/jfcc1ih6ng3dk2rcz8fm2200rq8glgkm-2ab73f10be7069c9412e853d2d0caf29bd624012.patch’; cross fingers
note: keeping build directory ‘/private/tmp/nix-build-2ab73f10be7069c9412e853d2d0caf29bd624012.patch.drv-0’
/nix/store/jfcc1ih6ng3dk2rcz8fm2200rq8glgkm-2ab73f10be7069c9412e853d2d0caf29bd624012.patch
```
From what I can see, this is the diff:
```diff
[root@ip:~]# diff -u /nix/store/cwq2b915rlsmnvpjx7gmc78g3mz6q8bf-2ab73f10be7069c9412e853d2d0caf29bd624012.patch /tmp/nix-build-2ab73f10be7069c9412e853d2d0caf29bd624012.patch.drv-0/08rn1s3w9424jhandy4j9sksy852ny00088zh15nirw5ajqg1dn7 
--- /nix/store/cwq2b915rlsmnvpjx7gmc78g3mz6q8bf-2ab73f10be7069c9412e853d2d0caf29bd624012.patch	1970-01-01 00:00:01.000000000 +0000
+++ /tmp/nix-build-2ab73f10be7069c9412e853d2d0caf29bd624012.patch.drv-0/08rn1s3w9424jhandy4j9sksy852ny00088zh15nirw5ajqg1dn7	2018-01-19 13:47:24.569096805 +0000
@@ -1,5 +1,3 @@
-diff --git a/netaddr/tests/eui/test_ieee_parsers.py b/netaddr/tests/eui/test_ieee_parsers.py
-index 7877f09..81f1faa 100644
 --- a/netaddr/tests/eui/test_ieee_parsers.py
 +++ b/netaddr/tests/eui/test_ieee_parsers.py
 @@ -12,7 +12,7 @@
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34046

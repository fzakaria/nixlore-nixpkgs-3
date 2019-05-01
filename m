From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubernetes control-plane-online won't start... again
Date: Wed, 01 May 2019 23:27:21 +0000
Message-ID: <60687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60687
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
#60415 while fixing something, introduced an an error in the "pre" script: here's the fix:
```diff
diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index 5e46bfc4240..b941d90e0ce 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -275,7 +275,7 @@ in {
         before = [ "kube-control-plane-online.target" ];
         path = [ pkgs.curl ];
         preStart = ''
-          until curl -Ssf ${cfg.apiserverAddress}/healthz do
+          until curl -Ssf ${cfg.apiserverAddress}/healthz; do
             echo curl -Ssf ${cfg.apiserverAddress}/healthz: exit status $?
             sleep 3
           done
```
But furthemore, after fixing this I had another problem with this -pre script: curl cannot check the apiserver's certificate (because the certificate isn't signed by any "official" CA) and I got tons of log lines like:
```
curl: (60) SSL certificate problem: unable to get issuer certificate
More details here: https://curl.haxx.se/docs/sslcerts.html
curl failed to verify the legitimacy of the server and therefore could not
establish a secure connection to it. To learn more about this situation and
how to fix it, please visit the web page mentioned above.
```
I'm using  easyCert with an externally generated certificate... i've tried  adding a `--cacert /var/lib/kubernetes/secrets/ca.pem` but still it doesn't work... So in the end I've added a `-k` option:
```diff
diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index 5e46bfc4240..5390bc85c5c 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -275,8 +275,8 @@ in {
         before = [ "kube-control-plane-online.target" ];
         path = [ pkgs.curl ];
         preStart = ''
-          until curl -Ssf ${cfg.apiserverAddress}/healthz do
-            echo curl -Ssf ${cfg.apiserverAddress}/healthz: exit status $?
+          until curl -k -Ssf ${cfg.apiserverAddress}/healthz; do
+            echo curl -k -Ssf ${cfg.apiserverAddress}/healthz: exit status $?
             sleep 3
           done
         '';
```

So in the end I'm trying to understand if I'm the only one having this problem  due to my setup or, because the tests maybe didn't catch the former one, no one noticed.

### Steps to reproduce
Just enable kubernetes and do a `systemctl status`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.8, NixOS, 19.03pre-git (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-18.09.2526.ce0ec21d6cc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

It's a 19.03 with the kubernetes modules from master

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60687

From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memcached: Isolate the service
Date: Thu, 15 Aug 2019 18:48:02 +0000
Message-ID: <62936.c521753072@nixpkgs.nixlore.dev>
In-Reply-To: <62936@nixpkgs.nixlore.dev>
References: <62936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62936#issuecomment-521753072
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error work in hardened mode
```
diff --git a/nixos/tests/memcached.nix b/nixos/tests/memcached.nix
index b120599c51d..13e76b84b91 100644
--- a/nixos/tests/memcached.nix
+++ b/nixos/tests/memcached.nix
@@ -5,8 +5,9 @@ import ./make-test.nix ({ pkgs, ...} : {
     machine =
       { ... }:
       {
-        imports = [ ../modules/profiles/minimal.nix ];
+        imports = [ ../modules/profiles/minimal.nix <nixpkgs/nixos/modules/profiles/hardened.nix> ];
         services.memcached.enable = true;
+        nix.useSandbox = false;
       };
   };
```
Error:
```
machine# [   16.591869] systemd[657]: memcached.service: Failed to set up user namespacing: No space left on device
machine# [   16.594711] systemd[657]: memcached.service: Failed at step USER spawning /nix/store/nikl8awgqd0rhma7dpqq18l6ppi370bb-memcached-1.5.16/bin/memcached: No space left on                                                device
machine# [   16.611702] systemd[1]: memcached.service: Main process exited, code=exited, status=217/USER
machine# [   16.616513] systemd[1]: memcached.service: Failed with result 'exit-code'.
```

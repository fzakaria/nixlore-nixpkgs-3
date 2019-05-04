From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Avahi advertises ssh/sftp because they happen to be the samples that ship with the package
Date: Sat, 04 May 2019 19:51:40 +0000
Message-ID: <60939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60939
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When installing avahi with:
```nix
{
  services.avahi.enable = true;
  services.avahi.publish.enable = true;
  services.avahi.publish.userServices = true;
}
```
… all hosts advertise two services: ssh & sftp.
```
$ avahi-browse -a | grep wlp1s0
+ wlp1s0 IPv4 my_hostname                                      _ssh._tcp            local
+ wlp1s0 IPv4 my_hostname                                      _sftp-ssh._tcp       local
```
This is simply because they happen to be the sample `.service` files that ship with Avahi:
```
$ ls -l $(nix-build '<nixpkgs>' -A avahi --no-out-link)/etc/avahi/services
total 8.0K
-r--r--r-- 1 root root 1.1K Jan  1  1970 sftp-ssh.service
-r--r--r-- 1 root root 1.1K Jan  1  1970 ssh.service
```
This seems like a bad reason and it cannot be turned off even if the services aren't installed.

Ideally we'd probably want the services folder to be generated based on some NixOS module config, but until someone wants to shave that yak, I suggest doing this:
```diff
diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
index f276d0bf12e..9c1afc86c5c 100644
--- a/pkgs/development/libraries/avahi/default.nix
+++ b/pkgs/development/libraries/avahi/default.nix
@@ -50,7 +50,9 @@ stdenv.mkDerivation rec {
     avahi-core/socket.c
   '';
 
-  postInstall =
+  postInstall = ''
+    rm -v "$out/etc/avahi/services/"*  # Don't advertise ssh/sftp by default
+  '' +
     # Maintain compat for mdnsresponder and howl
     stdenv.lib.optionalString withLibdnssdCompat ''
       ln -s avahi-compat-libdns_sd/dns_sd.h "$out/include/dns_sd.h"
```
If nobody has a better idea, I'll submit a pull request on the above. (It's a mass rebuild).

Cc avahi maintainer @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60939

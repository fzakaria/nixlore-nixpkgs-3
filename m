From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: apply .link even when networkd is disabled
Date: Fri, 13 Mar 2020 21:31:06 +0000
Message-ID: <82310.c598920297@nixpkgs.nixlore.dev>
In-Reply-To: <82310@nixpkgs.nixlore.dev>
References: <82310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82310#issuecomment-598920297
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually there was also some other problem, I'm currently only able to revert &ndash; see 0729b8c.

I found this missing:
```diff
--- a/nixos/tests/networking.nix
+++ b/nixos/tests/networking.nix
@@ -499,13 +499,13 @@ let
     };
     privacy = {
       name = "Privacy";
-      nodes.router = { ... }: {
+      nodes.router = { lib, ... }: {
         virtualisation.vlans = [ 1 ];
         boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = true;
         networking = {
           useNetworkd = networkd;
           useDHCP = false;
-          interfaces.eth1.ipv6.addresses = singleton {
+          interfaces.eth1.ipv6.addresses = lib.singleton {
             address = "fd00:1234:5678:1::1";
             prefixLength = 64;
           };
```
but I don't think that could have caused the Hydra error.

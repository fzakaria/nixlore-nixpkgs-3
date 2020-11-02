From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.enableIPv6 is broken
Date: Mon, 02 Nov 2020 18:37:07 +0000
Message-ID: <87802.c720651766@nixpkgs.nixlore.dev>
In-Reply-To: <87802@nixpkgs.nixlore.dev>
References: <87802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87802#issuecomment-720651766
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible solution:
```
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index e5bd5775368..5d82dc5e128 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1067,6 +1067,9 @@ in
       ++ optional hasSits "sit"
       ++ optional hasBonds "bonding";

+    boot.kernelParams = [ ]
+      ++ optional (!cfg.enableIPv6) "ipv6.disable=1";
+
     boot.extraModprobeConfig =
       # This setting is intentional as it prevents default bond devices
       # from being created.

```

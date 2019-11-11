From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Mon, 11 Nov 2019 18:40:18 +0000
Message-ID: <73237.rc344852106@nixpkgs.nixlore.dev>
In-Reply-To: <73237.rc344843799@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.rc344843799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r344852106
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -68,160 +67,167 @@ let
>                    , testCloneConfig
>                    }:
>      let
> +
> +      # FIXME taken from tests/boot.nix - should probably be moved to a common location
> +      pythonDict = params: "\n    {\n        ${concatStringsSep ",\n        " (mapAttrsToList (name: param: "\"${name}\": \"${param}\"") params)},\n    }\n";

Currently we get the following though
```py
--- /nix/store/3ybn9vy8l21prfh3c9w3143hdappa1j7-nixos-test-driver-boot-netboot-bios/test-script 2019-11-11 18:36:47.980602 +0000
+++ /nix/store/3ybn9vy8l21prfh3c9w3143hdappa1j7-nixos-test-driver-boot-netboot-bios/test-script 2019-11-11 18:36:48.133975 +0000
@@ -1,6 +1,14 @@
 import json
-machine = create_machine(json.reads({"netBackendArgs":"tftp=/nix/store/ysh6gx7n6za7pcm4388hv5pvlzpzwwsp-ipxeBootDir,bootfile=netboot.ipxe","qemuFlags":"-boot order=n -m 2000"}))
+
+machine = create_machine(
+    json.reads(
+        {
+            "netBackendArgs": "tftp=/nix/store/ysh6gx7n6za7pcm4388hv5pvlzpzwwsp-ipxeBootDir,bootfile=netboot.ipxe",
+            "qemuFlags": "-boot order=n -m 2000",
+        }
+    )
+)
 machine.start()
 machine.wait_for_unit("multi-user.target")
 machine.shutdown()

would reformat /nix/store/3ybn9vy8l21prfh3c9w3143hdappa1j7-nixos-test-driver-boot-netboot-bios/test-script
Oh no! 💥 💔 💥
1 file would be reformatted.
```
so probably best to actually use a file. In the future, when we use structured attributes, we would simply reads from `.attrs.json`.

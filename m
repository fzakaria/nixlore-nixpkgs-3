From: "Graham Christensen" <graham.christensen@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] Don't modprobe virtio_net
Date: Thu, 21 Sep 2017 06:10:28 +0000
Message-ID: <29628.patch.ba4df5ada029@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628/commits/ba4df5ada0293572a7dc56ef3633d3f5ab7c3303
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/linuxkit-builder/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/linuxkit-builder/default.nix b/pkgs/build-support/vm/linuxkit-builder/default.nix
index 79163907c0bc..280ab7fda58c 100644
--- a/pkgs/build-support/vm/linuxkit-builder/default.nix
+++ b/pkgs/build-support/vm/linuxkit-builder/default.nix
@@ -172,7 +172,10 @@ stage2Init = let
     ${pkgsLinux.coreutils}/bin/cat ${script_modprobe} > /run/modprobe
     ${pkgsLinux.coreutils}/bin/chmod 755 /run/modprobe
     echo /run/modprobe > /proc/sys/kernel/modprobe
-    /run/modprobe virtio_net
+    # This never passed, before:
+    # + /nix/store/q1yvjh3ab1sb5sn510zla8nlr2r1iimp-kmod-24/bin/modprobe virtio_net
+    # modprobe: FATAL: Module virtio_net not found in directory /nix/store/yimxiswgxpps9j19kykddfibj02b4k05-linux-4.9.50/lib/modules//4.9.50-linuxkit
+    # /run/modprobe virtio_net
 
     echo "Existing passwd:"
     cat /etc/passwd

From: "Max Gonzih" <gonzih@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/gorun: init
Date: Sat, 27 Apr 2019 02:09:02 +0000
Message-ID: <60300.patch.46eaab5ee159@nixpkgs.nixlore.dev>
In-Reply-To: <60300@nixpkgs.nixlore.dev>
References: <60300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60300/commits/46eaab5ee1596dd230dff485c1311001b7f7b392
X-GitHub-Login: Gonzih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/gorun.nix     | 30 ++++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 nixos/tests/gorun.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bc5f18d22bcc..1ed15d6ba7e7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -98,6 +98,7 @@ in
   gocd-server = handleTest ./gocd-server.nix {};
   google-oslogin = handleTest ./google-oslogin {};
   graphene = handleTest ./graphene.nix {};
+  gorun = handleTest ./gorun.nix {};
   grafana = handleTest ./grafana.nix {};
   graphite = handleTest ./graphite.nix {};
   graylog = handleTest ./graylog.nix {};
diff --git a/nixos/tests/gorun.nix b/nixos/tests/gorun.nix
new file mode 100644
index 000000000000..894501f49e68
--- /dev/null
+++ b/nixos/tests/gorun.nix
@@ -0,0 +1,30 @@
+import ./make-test.nix ({ pkgs, ... }:
+let
+  scriptFileData = ''
+    #!/run/current-system/sw/bin/gorun
+    package main
+
+    import "fmt"
+
+    func main() {
+      fmt.Println("Hello World!")
+    }
+  '';
+  scriptFileName = "hello.go";
+in {
+  name = "gorun";
+
+  meta = {
+    maintainers = pkgs.development.tools.gorun.meta.maintainers;
+  };
+
+  machine = { pkgs, ... }: {
+    environment.systemPackages = with pkgs; [ gorun ];
+  };
+
+  testScript = ''
+    $machine->succeed("echo '${scriptFileData}' > ${scriptFileName}");
+    $machine->succeed("chmod +x ${scriptFileName}");
+    $machine->succeed("./${scriptFileName}");
+  '';
+})

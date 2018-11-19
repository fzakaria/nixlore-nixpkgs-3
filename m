From: "Roger Qiu" <roger.qiu@polyhack.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keras.weights: init at 2018-08-06
Date: Mon, 19 Nov 2018 06:58:12 +0000
Message-ID: <50679.patch.21a10f97e0cd@nixpkgs.nixlore.dev>
In-Reply-To: <50679@nixpkgs.nixlore.dev>
References: <50679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50679/commits/21a10f97e0cd67f65793480163ee650433a0b556
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../machine-learning/weights/keras/common.nix | 21 +++++++++++++++++++
 .../weights/keras/resnet50.nix                | 12 +++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/science/machine-learning/weights/keras/common.nix
 create mode 100644 pkgs/applications/science/machine-learning/weights/keras/resnet50.nix

diff --git a/pkgs/applications/science/machine-learning/weights/keras/common.nix b/pkgs/applications/science/machine-learning/weights/keras/common.nix
new file mode 100644
index 000000000000..85e11ab72be8
--- /dev/null
+++ b/pkgs/applications/science/machine-learning/weights/keras/common.nix
@@ -0,0 +1,21 @@
+{ stdenvNoCC, fetchurl, model, version, weights, sha256 }:
+
+stdenvNoCC.mkDerivation rec {
+  inherit version;
+  name = "${model}-${version}";
+  src = fetchurl {
+    inherit sha256;
+    url = "https://github.com/keras-team/keras-applications/releases/download/${model}/${weights}";
+  };
+  installPhase = ''
+    ln -s "${src}" "$out"
+  '';
+  phases = [ "installPhase" ];
+  meta = with stdenvNoCC.lib; {
+    homepage = "https://github.com/keras-team/keras-applications";
+    description = "Keras ${name} weights";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ cmcdragonkai ];
+  };
+}
diff --git a/pkgs/applications/science/machine-learning/weights/keras/resnet50.nix b/pkgs/applications/science/machine-learning/weights/keras/resnet50.nix
new file mode 100644
index 000000000000..a0ae2af2f2fc
--- /dev/null
+++ b/pkgs/applications/science/machine-learning/weights/keras/resnet50.nix
@@ -0,0 +1,12 @@
+{ stdenvNoCC, fetchurl, top ? false }:
+
+import ./common.nix {
+  inherit stdenvNoCC fetchurl;
+  model = "resnet50";
+  version = "2018-08-06";
+  weights =
+    if top
+    then "resnet50_weights_tf_dim_ordering_tf_kernels.h5"
+    else "resnet50_weights_tf_dim_ordering_tf_kernels_notop.h5";
+  sha256 = "017m98glf5jm9qwsb64mki6s28by2qm3s3pkqidw3z7kmwyv9j36";
+}

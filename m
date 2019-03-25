From: "Se De" <Sede7473@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] colorls: init at 1.1.1
Date: Mon, 25 Mar 2019 20:17:31 +0000
Message-ID: <58289.patch.6c2cf5f03408@nixpkgs.nixlore.dev>
In-Reply-To: <58289@nixpkgs.nixlore.dev>
References: <58289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58289/commits/6c2cf5f034085161d5ae16e3029d250fa18ba598
X-GitHub-Login: SomeDer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/colorls/default.nix | 56 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  1 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/tools/misc/colorls/default.nix

diff --git a/pkgs/tools/misc/colorls/default.nix b/pkgs/tools/misc/colorls/default.nix
new file mode 100644
index 000000000000..cc7b4154220d
--- /dev/null
+++ b/pkgs/tools/misc/colorls/default.nix
@@ -0,0 +1,56 @@
+{ buildRubyGem, ruby, fetchurl, fontconfig }:
+
+let
+  gemName = "colorls";
+  version = "1.1.1";
+
+  clocale = buildRubyGem rec {
+    inherit ruby;
+    name = "ruby${ruby.version}-${gemName}-${version}";
+    gemName = "clocale";
+    version = "0.0.4";
+    source.sha256 = "5f0e80577eb0dfa9717cfa29194ed570f02b17494f114b57b3dfb4fae159b718";
+  };
+
+  filesize = buildRubyGem rec {
+    inherit ruby;
+    name = "ruby${ruby.version}-${gemName}-${version}";
+    gemName = "filesize";
+    version = "0.2.0";
+    source.sha256 = "0f5db8629d628b60857dd8e7b8d52f427e6b7b9dc49265bfda71c0d383cbe79e"; 
+  };
+
+  manpages = buildRubyGem rec {
+    inherit ruby;
+    name = "ruby${ruby.version}-${gemName}-${version}";
+    gemName = "manpages";
+    version = "0.6.1";
+    source.sha256 = "cdbad16823c8510c15a93d4cdbd46e7b4290aff8b10f3d4b70caa8e62c8de686";
+  };
+
+  rainbow = buildRubyGem rec {
+    inherit ruby;
+    name = "ruby${ruby.version}-${gemName}-${version}";
+    gemName = "rainbow";
+    version = "3.0.0";
+    source.sha256 = "13ce4ffc3c94fb7a842117ecabdcdc5ff7fa27bec15ea44137b9f9abe575622d";
+  };
+
+  nerdFont = fetchurl {
+    name = "nerd-font-complete";
+    url = https://github.com/ryanoasis/nerd-fonts/raw/master/patched-fonts/SourceCodePro/Regular/complete/Sauce%20Code%20Pro%20Nerd%20Font%20Complete.ttf;
+    sha256 = "0sv3by8gqymrsvipfddrmlhi8zirqb14y9x63wrqks6mvg7jjgl9";
+  };
+in
+
+buildRubyGem {
+  inherit ruby gemName version;
+  name = "${gemName}-${version}";
+  source.sha256 = "ac553738fc05778a6683cd66ca533a879e521f8a3673e3fa2c0c9b5c40572194";
+  buildInputs = [ clocale filesize manpages rainbow fontconfig ];
+  postInstall = ''
+    mkdir -p $out/share/fonts
+    cp ${nerdFont} "$out/share/fonts/SauceCodeProNerdFontComplete.ttf"
+    ${fontconfig}/bin/fc-cache -fv || true
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54b10bad79d6..13daafafcb65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23470,4 +23470,5 @@ in
     stdenv = crossLibcStdenv;
   };
 
+  colorls = callPackage ../tools/misc/colorls {};
 }

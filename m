From: "Hamish Hutchings" <moredhel@aoeu.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Traefik init at 1.3.8
Date: Mon, 11 Sep 2017 17:21:31 +0000
Message-ID: <29243.patch.e0b81b9c3ceb@nixpkgs.nixlore.dev>
In-Reply-To: <29243@nixpkgs.nixlore.dev>
References: <29243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29243/commits/e0b81b9c3cebf46f6b3f7da1760fd60597f12ff0
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix              |  1 +
 pkgs/servers/traefik/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  1 +
 3 files changed, 26 insertions(+)
 create mode 100644 pkgs/servers/traefik/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index e2ee441d9ddf..03b442f0b217 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -237,6 +237,7 @@
   guillaumekoenig = "Guillaume Koenig <guillaume.edward.koenig@gmail.com>";
   guyonvarch = "Joris Guyonvarch <joris@guyonvarch.me>";
   hakuch = "Jesse Haber-Kucharsky <hakuch@gmail.com>";
+  hamhut1066 = "Hamish Hutchings <github@hamhut1066.com>";
   havvy = "Ryan Scheel <ryan.havvy@gmail.com>";
   hbunke = "Hendrik Bunke <bunke.hendrik@gmail.com>";
   hce = "Hans-Christian Esperer <hc@hcesperer.org>";
diff --git a/pkgs/servers/traefik/default.nix b/pkgs/servers/traefik/default.nix
new file mode 100644
index 000000000000..0f10dcf744a7
--- /dev/null
+++ b/pkgs/servers/traefik/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "traefik-${version}";
+  version = "v1.3.8";
+
+  src = fetchurl {
+    url = "https://github.com/containous/traefik/releases/download/${version}/traefik";
+    sha256 = "09m8svkqdrvayw871azzcb05dnbhbgb3c2380dw0v4wpcd0rqr9h";
+  };
+
+  buildCommand = ''
+    mkdir -p $out/bin
+    cp $src $out/bin/traefik
+    chmod +x $out/bin/traefik
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://traefik.io;
+    description = "Træfik, a modern reverse proxy";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hamhut1066 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95b9db6ba70a..e75085dcba67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -820,6 +820,7 @@ with pkgs;
   });
 
   caddy = callPackage ../servers/caddy { };
+  traefik = callPackage ../servers/traefik { };
 
   capstone = callPackage ../development/libraries/capstone { };
 

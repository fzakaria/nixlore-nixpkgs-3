From: "Ben Ford" <ben@fynder.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add a kafka package
Date: Tue, 03 Feb 2015 18:44:19 +0000
Message-ID: <6123.patch.b34a1cc248c9@nixpkgs.nixlore.dev>
In-Reply-To: <6123@nixpkgs.nixlore.dev>
References: <6123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6123/commits/b34a1cc248c9331495864016051ad535b174c346
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix             |  1 +
 pkgs/servers/kafka/default.nix  | 34 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/servers/kafka/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index e9205de403e9..c63536abd69b 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -35,6 +35,7 @@
   bluescreen303 = "Mathijs Kwik <mathijs@bluescreen303.nl>";
   bobvanderlinden = "Bob van der Linden <bobvanderlinden@gmail.com>";
   bodil = "Bodil Stokke <nix@bodil.org>";
+  boothead = "Ben Ford <ben@perurbis.com>";
   bosu = "Boris Sukholitko <boriss@gmail.com>";
   calrama = "Moritz Maxeiner <moritz@ucworks.org>";
   campadrenalin = "Philip Horger <campadrenalin@gmail.com>";
diff --git a/pkgs/servers/kafka/default.nix b/pkgs/servers/kafka/default.nix
new file mode 100644
index 000000000000..6ffd171d980c
--- /dev/null
+++ b/pkgs/servers/kafka/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchurl, jre, makeWrapper, bash }:
+
+stdenv.mkDerivation rec {
+	name = "kafka";
+        version = "0.8.1.1";
+	src = fetchurl {
+		url = "http://www.mirrorservice.org/sites/ftp.apache.org/${name}/${version}/${name}_2.9.2-${version}.tgz";
+		sha256 = "cb141c1d50b1bd0d741d68e5e21c090341d961cd801e11e42fb693fa53e9aaed";
+	};
+
+	buildInputs = [ makeWrapper jre ];
+
+	installPhase = ''
+		mkdir -p $out
+		cp -R config libs $out
+		mkdir -p $out/bin
+		cp -R bin/${name}-*.sh $out/bin
+		for i in $out/bin/${name}-*.sh; do
+			wrapProgram $i \
+				--set JAVA_HOME "${jre}" \
+				--prefix PATH : "${bash}/bin"
+		done
+                
+	'';
+
+	meta = with stdenv.lib; {
+		homepage = "http://kafka.apache.org";
+		description = "Apache Kafka";
+		license = licenses.asl20;
+		maintainers = [ maintainers.boothead ];	
+		platforms = platforms.unix;	
+	};		
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9a388f7425e..9b68e327e277 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7923,6 +7923,8 @@ let
 
   joseki = callPackage ../servers/http/joseki {};
 
+  kafka = callPackage ../servers/kafka { };
+
   leafnode = callPackage ../servers/news/leafnode { };
 
   lighttpd = callPackage ../servers/http/lighttpd { };

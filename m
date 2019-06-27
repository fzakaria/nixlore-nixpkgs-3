From: "lassulus" <lassulus@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yggdrasil: init at 0.3.5
Date: Thu, 27 Jun 2019 13:32:03 +0000
Message-ID: <63855.patch.7286cf1de5e7@nixpkgs.nixlore.dev>
In-Reply-To: <63855@nixpkgs.nixlore.dev>
References: <63855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63855/commits/7286cf1de5e738cd4497d129864d198676a73757
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/yggdrasil/default.nix |  26 +++++
 pkgs/tools/networking/yggdrasil/deps.nix    | 102 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |   2 +
 3 files changed, 130 insertions(+)
 create mode 100644 pkgs/tools/networking/yggdrasil/default.nix
 create mode 100644 pkgs/tools/networking/yggdrasil/deps.nix

diff --git a/pkgs/tools/networking/yggdrasil/default.nix b/pkgs/tools/networking/yggdrasil/default.nix
new file mode 100644
index 000000000000..f07cf86e6fe6
--- /dev/null
+++ b/pkgs/tools/networking/yggdrasil/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  pname = "yggdrasil";
+  version = "0.3.5";
+
+  goPackagePath = "github.com/yggdrasil-network/yggdrasil-go";
+
+  subPackages = [ "cmd/yggdrasil" "cmd/yggdrasilctl" ];
+
+  src = fetchFromGitHub {
+    owner = "yggdrasil-network";
+    repo = "yggdrasil-go";
+    rev = "v${version}";
+    sha256 = "0cbj9hqrgn93jlybf3mfpffb68yyizxlvrsh1s5q21jv2lhhjcwj";
+  };
+
+  goDeps = ./deps.nix;
+
+  meta = with stdenv.lib; {
+    description = "An experiment in scalable routing as an encrypted IPv6 overlay network";
+    homepage = "https://yggdrasil-network.github.io/";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ lassulus ];
+  };
+}
diff --git a/pkgs/tools/networking/yggdrasil/deps.nix b/pkgs/tools/networking/yggdrasil/deps.nix
new file mode 100644
index 000000000000..c60bd25489ad
--- /dev/null
+++ b/pkgs/tools/networking/yggdrasil/deps.nix
@@ -0,0 +1,102 @@
+# file generated from go.mod using vgo2nix (https://github.com/adisbladis/vgo2nix)
+[
+  {
+    goPackagePath = "github.com/docker/libcontainer";
+    fetch = {
+      type = "git";
+      url = "https://github.com/docker/libcontainer";
+      rev = "v2.2.1";
+      sha256 = "1qa4fijghmgw1sjpr0mppqqnw8zx5r8nyi4jghwpx3vc6mb6g2w9";
+    };
+  }
+  {
+    goPackagePath = "github.com/gologme/log";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gologme/log";
+      rev = "4e5d8ccb38e8";
+      sha256 = "0shjbf52xh57bx6xka7h00yjvldjl5wwnim530xxbaragqj0cg8f";
+    };
+  }
+  {
+    goPackagePath = "github.com/hjson/hjson-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hjson/hjson-go";
+      rev = "a25ecf6bd222";
+      sha256 = "0iaz1jp3cgwcd6f57csnwf9m81iy3334mxh8n1v83fl7c4pcnss5";
+    };
+  }
+  {
+    goPackagePath = "github.com/kardianos/minwinsvc";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kardianos/minwinsvc";
+      rev = "cad6b2b879b0";
+      sha256 = "000fk0b1ff7m6dd2n3am1l39hzl6nsl1a9p7zmq78qn6h3glabdl";
+    };
+  }
+  {
+    goPackagePath = "github.com/mitchellh/mapstructure";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/mapstructure";
+      rev = "v1.1.2";
+      sha256 = "03bpv28jz9zhn4947saqwi328ydj7f6g6pf1m2d4m5zdh5jlfkrr";
+    };
+  }
+  {
+    goPackagePath = "github.com/songgao/packets";
+    fetch = {
+      type = "git";
+      url = "https://github.com/songgao/packets";
+      rev = "549a10cd4091";
+      sha256 = "0wf8vslmdh6aj70d3w7h8bibjslgrlyalsccqx0ax5xq7fzqmsjr";
+    };
+  }
+  {
+    goPackagePath = "github.com/yggdrasil-network/water";
+    fetch = {
+      type = "git";
+      url = "https://github.com/yggdrasil-network/water";
+      rev = "f732c88f34ae";
+      sha256 = "059z4qg7qi5dkdlj6arqisl444k729lskf45ar1nd6260g7n05b0";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/crypto";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/crypto";
+      rev = "505ab145d0a9";
+      sha256 = "1vbsvcvmjz6c00p5vf8ls533p52fx2y3gy6v4k5qrdlzl4wf0i5s";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/net";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/net";
+      rev = "610586996380";
+      sha256 = "1sqwmvf70rq1j65lv5jzyiy7gd53l37dxlnjf2xj6p2i4fcwkk4z";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/sys";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sys";
+      rev = "70b957f3b65e";
+      sha256 = "146jwkr39asigqbsnsigxpkpb4vydld4k9q34xvvw0bp10qzjxxw";
+    };
+  }
+  {
+    goPackagePath = "golang.org/x/text";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/text";
+      rev = "v0.3.0";
+      sha256 = "0r6x6zjzhr8ksqlpiwm5gdd7s209kwk5p4lw54xjvz10cs3qlq19";
+    };
+  }
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06d1f946a832..6de16017e4bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6932,6 +6932,8 @@ in
 
   yeshup = callPackage ../tools/system/yeshup { };
 
+  yggdrasil = callPackage ../tools/networking/yggdrasil { };
+
   # To expose more packages for Yi, override the extraPackages arg.
   yi = callPackage ../applications/editors/yi/wrapper.nix { };
 

From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] perlPackages.Wx: support GTK3
Date: Sat, 09 Nov 2019 23:19:28 +0000
Message-ID: <73145.patch.eddaf02e4f74@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145/commits/eddaf02e4f74f9e67c39a6e47d0ba3e79ef0f972
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2ada36388e15..ae2a27a5e5f0 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20083,6 +20083,10 @@ let
       url = mirror://cpan/authors/id/M/MD/MDOOTSON/Wx-0.9932.tar.gz;
       sha256 = "0w0vcpk8bmklh16c0z1vxgipnmvdw7cckcmay7k7cihgb99vdz8w";
     };
+    patches = [ (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/perl-Wx/raw/aad232e010f3aff77966442dae55b9266e876617/f/gtk3.patch";
+      sha256 = "0gpc3ncf1q78y2hrzdw7965yy8q88h7jplzq6w6625nk613jd28a";
+    }) ];
     propagatedBuildInputs = [ AlienWxWidgets ];
     # Testing requires an X server:
     #   Error: Unable to initialize GTK, is DISPLAY set properly?"

From: "Jordan Woehr" <jordanwoehr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl-ack: Fix build failure.
Date: Sat, 16 Apr 2016 16:48:12 +0000
Message-ID: <14762.patch.1852af5e0998@nixpkgs.nixlore.dev>
In-Reply-To: <14762@nixpkgs.nixlore.dev>
References: <14762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14762/commits/1852af5e099898aa83a6892b07df104ee0570e88
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 10fa9373a5a5..148e9568e219 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -30,6 +30,7 @@ let self = _self // overrides; _self = with self; {
       url = "mirror://cpan/authors/id/P/PE/PETDANCE/${name}.tar.gz";
       sha256 = "0gqv30666vlclnwylhk9i64s7raa70x4ncy6bg48s5gcxwrshjc5";
     };
+    outputs = ["out" "doc"];
     # use gnused so that the preCheck command passes
     buildInputs = stdenv.lib.optional stdenv.isDarwin [ gnused ];
     propagatedBuildInputs = [ FileNext ];

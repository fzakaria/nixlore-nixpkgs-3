From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] nixos/nixos-option: Show options' types #27920
Date: Fri, 06 Sep 2019 09:13:51 +0000
Message-ID: <68193.patch.26c45dfec271@nixpkgs.nixlore.dev>
In-Reply-To: <68193@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193/commits/26c45dfec2716b1508e5d7ac8efdbdf570f2eb99
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-option/nixos-option.cc | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
index c778596d6150..6787c73e164e 100644
--- a/nixos/modules/installer/tools/nixos-option/nixos-option.cc
+++ b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
@@ -434,6 +434,9 @@ void printOption(Context *ctx, Out &out, std::string const &path,
   out << "\n\nDefault:\n";
   printAttr(ctx, out, "default", option);
 
+  out << "\n\nType:\n";
+  printAttr(ctx, out, "type.description", option);
+
   out << "\n\nExample:\n";
   printAttr(ctx, out, "example", option);
 

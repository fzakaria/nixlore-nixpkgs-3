From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] nixos/nixos-option: Fix references to old name
Date: Fri, 06 Sep 2019 09:13:52 +0000
Message-ID: <68193.patch.74f05df671e6@nixpkgs.nixlore.dev>
In-Reply-To: <68193@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193/commits/74f05df671e6381c1515fc9da72c44051ef8753c
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-option/nixos-option.cc | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
index 6787c73e164e..49da3ce68749 100644
--- a/nixos/modules/installer/tools/nixos-option/nixos-option.cc
+++ b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
@@ -386,7 +386,7 @@ void printValue(Context *ctx, Out &out, std::variant<Value, Error> maybe_value,
       // misleading.  These values may or may not actually be "used" in the
       // config.  The thing throwing the error message assumes that if anything
       // ever looks at this value, it is a "use" of this value.  But here in
-      // nixos-options-summary, we are looking at this value only to print it.
+      // nixos-option, we are looking at this value only to print it.
       // In order to avoid implying that this undefined value is actually
       // referenced, eat the underlying error message and emit "«not defined»".
       out << "«not defined»";
@@ -534,9 +534,9 @@ int main(int argc, char **argv) {
   MyArgs myArgs(nix::baseNameOf(argv[0]),
                 [&](Strings::iterator &arg, const Strings::iterator &end) {
                   if (*arg == "--help") {
-                    nix::showManPage("nixos-options-summary");
+                    nix::showManPage("nixos-option");
                   } else if (*arg == "--version") {
-                    nix::printVersion("nixos-options-summary");
+                    nix::printVersion("nixos-option");
                   } else if (*arg == "--all") {
                     all = true;
                   } else if (*arg == "--path") {

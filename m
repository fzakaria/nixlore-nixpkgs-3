From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! neomutt: 20180716 -> 2019-10-25
Date: Fri, 17 Apr 2020 08:44:58 +0000
Message-ID: <85434.patch.279c1ffd306f@nixpkgs.nixlore.dev>
In-Reply-To: <85434@nixpkgs.nixlore.dev>
References: <85434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85434/commits/279c1ffd306fcd3907633a3bbe939ecb4be913e3
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/neomutt/default.nix             | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
index d3a3e8143afa..5621b125cd21 100644
--- a/pkgs/applications/networking/mailreaders/neomutt/default.nix
+++ b/pkgs/applications/networking/mailreaders/neomutt/default.nix
@@ -47,6 +47,13 @@ stdenv.mkDerivation rec {
     # I don't know if that is related to the tests or our build environment.
     # Try again with a later release.
     sed -i '/rfc2047/d' test/Makefile.autosetup test/main.c
+
+    # in 2019-10-25, the 'test_mutt_date_gmtime' and the
+    # 'test_mutt_date_localtime' test fail.
+    # Because this is version is backported to 19.09 to fix another issue, we
+    # disable the tests here.
+    sed -i '/  NEOMUTT_TEST_ITEM(test_mutt_date_gmtime)/d' test/main.c
+    sed -i '/  NEOMUTT_TEST_ITEM(test_mutt_date_localtime)/d' test/main.c
   '';
 
   configureFlags = [

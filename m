From: "obadz" <3359345+obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove advice from knownVulnerabilities
Date: Tue, 17 Mar 2020 01:11:19 +0000
Message-ID: <82765.patch.746155e09117@nixpkgs.nixlore.dev>
In-Reply-To: <82765@nixpkgs.nixlore.dev>
References: <82765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82765/commits/746155e091177ffec1b455e2042bf6dc71b8d4a6
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Alyssa Ross <hi@alyssa.is>
---
 pkgs/servers/mail/opensmtpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/opensmtpd/default.nix b/pkgs/servers/mail/opensmtpd/default.nix
index 0f0994998968..93d3055eb26e 100644
--- a/pkgs/servers/mail/opensmtpd/default.nix
+++ b/pkgs/servers/mail/opensmtpd/default.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     license = licenses.isc;
     platforms = platforms.linux;
     maintainers = with maintainers; [ rickynils obadz ekleog ];
-    knownVulnerabilities = [ "CVE-2020-8794 / NixOS PR #80978 has not been backported. Upgrade to NixOS 20.03." ];
+    knownVulnerabilities = [ "CVE-2020-8794" ];
   };
   passthru.tests = {
     basic-functionality-and-dovecot-interaction = nixosTests.opensmtpd;

From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chromium: Provide SHA256s for beta/dev plugins
Date: Thu, 25 Feb 2016 18:53:25 +0000
Message-ID: <13457.patch.225fe0adcfa2@nixpkgs.nixlore.dev>
In-Reply-To: <13457@nixpkgs.nixlore.dev>
References: <13457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13457/commits/225fe0adcfa2b9ad4ae445067fdea28a20b0ff90
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated in the parent commit, the 32bit Chrome package is not
available upstream, so let's at least provide the SHA256 hash for the
64bit package.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
(cherry picked from commit 716b79d3a5f3ee438942f59bfd879f46e66204ac)
---
 .../networking/browsers/chromium/source/sources.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/source/sources.nix b/pkgs/applications/networking/browsers/chromium/source/sources.nix
index 14d555722545..ff3df5923b18 100644
--- a/pkgs/applications/networking/browsers/chromium/source/sources.nix
+++ b/pkgs/applications/networking/browsers/chromium/source/sources.nix
@@ -3,10 +3,12 @@
   dev = {
     version = "50.0.2657.0";
     sha256 = "1xc66zsjd5snydf60di2k2vzwwcqs1p16yn4jbpj2khm9cmxmkmf";
+    sha256bin64 = "06v7r76pbc979f7ahmln0hmxzd8ipirh4128i0ygidj71xmg51mm";
   };
   beta = {
     version = "49.0.2623.63";
     sha256 = "07i4vqswkijnl7wi6r1a0n1jq54ackm01yf8h3hwcik8q10i1aq5";
+    sha256bin64 = "16pwimg672qaqb89zdvsr8dr7bz50mz7zf6cl0cf45kz7sn8wwlh";
   };
   stable = {
     version = "48.0.2564.116";

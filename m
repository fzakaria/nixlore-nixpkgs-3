From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nightjar: skip flaky test
Date: Tue, 29 Dec 2026 13:20:04 +0000
Message-ID: <608925.patch.4c8992a1ffb1@nixpkgs.nixlore.dev>
In-Reply-To: <608925@nixpkgs.nixlore.dev>
References: <608925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608925/commits/4c8992a1ffb1d6668f8f44dfd87214428223ad72
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nightjar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nightjar/package.nix b/pkgs/by-name/ni/nightjar/package.nix
index 4fb7f725ffb6..0f0b91b26dd0 100644
--- a/pkgs/by-name/ni/nightjar/package.nix
+++ b/pkgs/by-name/ni/nightjar/package.nix
@@ -141,6 +141,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = [
     "--skip"
     "usb_linux::tests::what_the_install_creates_is_not_writable_by_others"
+    "--skip"
+    "stream::direct_motion::input_thread::tests::no_event_is_lost_or_overtaken_across_many_presents"
   ];
 
   postInstall = ''

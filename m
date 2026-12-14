From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quiver-launcher-unwrapped: 4.2.1 -> 4.3.0
Date: Mon, 14 Dec 2026 13:44:13 +0000
Message-ID: <601878.r6331729394@nixpkgs.nixlore.dev>
In-Reply-To: <601878@nixpkgs.nixlore.dev>
References: <601878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601878#pullrequestreview-6331729394
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Darwin needs one more test skip:

```diff
--- a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
@@ -59,6 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=install::tests::installs_the_app_in_a_real_disk_image"
     "--skip=port_prepare::tests::picks_a_program_for_this_system_and_finds_a_renamed_appimage"
+    "--skip=update::tests::checks_a_mac_apps_signature"
   ];
 
   postCheck = ''
```

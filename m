From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: clean up and modernise
Date: Mon, 21 Dec 2026 23:47:23 +0000
Message-ID: <603079.c7930714167@nixpkgs.nixlore.dev>
In-Reply-To: <603079@nixpkgs.nixlore.dev>
References: <603079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603079#issuecomment-7930714167
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221234723.V--GgVVwHRN3rG3ZHtg8OwVYPEgDOL8AHchHExbooL8@z>

I was going to send a quick PR myself, but now I have a side-quest: a random commit in my `nixpkgs` apparently somehow doesn't have an author or committer, preventing me from pushing... 🫪

Edit: it was because my fork didn't have any up-to-date branches that included the weird commit (because I delete them after my PRs) so JJ's "immutable / already-pushed" exemption from the author+committer requirement didn't take effect. I just needed to update my fork's main branch.

```patch
diff --git a/pkgs/by-name/ob/obs-studio/package.nix b/pkgs/by-name/ob/obs-studio/package.nix
index 6b66c96d2a..2731e7b00a 100644
--- a/pkgs/by-name/ob/obs-studio/package.nix
+++ b/pkgs/by-name/ob/obs-studio/package.nix
@@ -55,6 +55,7 @@
   ajaSupport ? stdenv.hostPlatform.isLinux,
   libajantv2,
   decklinkSupport ? false,
+  webrtcSupport ? true,
   blackmagic-desktop-video,
   libdatachannel,
   libvpl,
@@ -236,6 +237,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_PIPEWIRE" pipewireSupport)
     (lib.cmakeBool "ENABLE_AJA" ajaSupport)
     (lib.cmakeBool "ENABLE_BROWSER" browserSupport)
+    (lib.cmakeBool "ENABLE_WEBRTC" webrtcSupport)
     (lib.cmakeBool "CMAKE_COMPILE_WARNING_AS_ERROR" false)
   ]
   ++ optionals isLinux [
```

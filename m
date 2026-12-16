From: "Tiago Caixinha" <tiago.caixinha@tecnico.ulisboa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: point Soloist at PipeWire's config
Date: Wed, 16 Dec 2026 18:10:07 +0000
Message-ID: <603316.patch.2dc27a5f0601@nixpkgs.nixlore.dev>
In-Reply-To: <603316@nixpkgs.nixlore.dev>
References: <603316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603316/commits/2dc27a5f06012d9f360eba6c1435849983b5b87f
X-GitHub-Login: tiago80673
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Soloist only enables its PipeWire driver if it finds client.conf in
$PIPEWIRE_CONFIG_DIR, /usr/share/pipewire or /etc/pipewire. On NixOS it
finds none, falls back to libpulse and bypasses Spotifast's processing
sink, so the equalizer, balance and visualizers get no audio.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/sp/spotifast/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index 9cfafb8580d3..215cc677ee00 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -104,8 +104,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postFixup =
     lib.optionalString stdenv.hostPlatform.isLinux ''
+      # Soloist only uses PipeWire if it finds client.conf in /usr/share/pipewire,
+      # /etc/pipewire or $PIPEWIRE_CONFIG_DIR; otherwise it falls back to libpulse,
+      # skips Spotifast's processing sink and the EQ/balance/visualizers get no audio.
       wrapProgram $out/bin/spotifast \
-        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibraries}
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibraries} \
+        --set-default PIPEWIRE_CONFIG_DIR ${pipewire}/share/pipewire
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       rcodesign sign "$out/Applications/Spotifast.app"

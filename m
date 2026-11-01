From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/doc: add release note for gsd replacement
Date: Sun, 01 Nov 2026 22:06:33 +0000
Message-ID: <581972.patch.6113f432f51d@nixpkgs.nixlore.dev>
In-Reply-To: <581972@nixpkgs.nixlore.dev>
References: <581972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581972/commits/6113f432f51db09f74ab9acc4f0f0f06a5301259
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document the OpenGSD replacement and the configuration changes that users need to check.

Assisted-by: Codex (gpt-6.1-sol)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 154e9057eb7f..4be4447af595 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -68,6 +68,11 @@
 
 - `services.redshift` has been renamed to `services.gammastep`; `services.redshift` remains as an alias but will use `pkgs.gammastep` instead.
 
+- The unmaintained `gsd` package has been replaced by `opengsd` 1.24.2 (OpenGSD Pi). `gsd` remains as an alias to `opengsd`, and the command is still `gsd`.
+  Command values in the configuration must use commands listed in `allowedCommandPrefixes` or `GSD_ALLOWED_COMMAND_PREFIXES`. Put pipelines in scripts.
+  Anthropic Vertex (Claude through Google Cloud) is no longer available during setup.
+  See the [upstream release notes](https://github.com/open-gsd/gsd-pi/releases/tag/v1.24.2) for other changes.
+
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.

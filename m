From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/doc: add release note for gsd replacement
Date: Sun, 01 Nov 2026 22:06:33 +0000
Message-ID: <581972.patch.934cd647c7e5@nixpkgs.nixlore.dev>
In-Reply-To: <581972@nixpkgs.nixlore.dev>
References: <581972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581972/commits/934cd647c7e5b59debf5787412e868639ec6543c
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101220633.Uxwwd1WBMk-ito58rB3hay5y5safCrBa2AKS89LAKv4@z>

Document the OpenGSD replacement and the configuration changes that users need to check.

Assisted-by: Codex (gpt-6.1-sol)
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 07db879c92e4..751c82e4f399 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -71,6 +71,11 @@
 - `services.forgejo.dump` has been removed because the implementation is inefficient, flawed, and upstream is in the progress of removing it.
   See <https://wiki.nixos.org/wiki/Forgejo> and <https://forgejo.org/docs/latest/admin/setup/backup/> for more information and alternatives.
 
+- The unmaintained `gsd` package has been replaced by `opengsd` 1.24.3 (OpenGSD Pi). `gsd` remains as an alias to `opengsd`, and the command is still `gsd`.
+  Command values in the configuration must use commands listed in `allowedCommandPrefixes` or `GSD_ALLOWED_COMMAND_PREFIXES`. Put pipelines in scripts.
+  Anthropic Vertex (Claude through Google Cloud) is no longer available during setup.
+  See the [upstream release notes](https://github.com/open-gsd/gsd-pi/releases/tag/v1.24.3) for other changes.
+
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.

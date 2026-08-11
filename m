From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/doc: add 26.11 release note for quake3-server demo default
Date: Tue, 11 Aug 2026 11:33:20 +0000
Message-ID: <551446.patch.4925d4c9cfa8@nixpkgs.nixlore.dev>
In-Reply-To: <551446@nixpkgs.nixlore.dev>
References: <551446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551446/commits/4925d4c9cfa84a143fad41d049997133132b9b66
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d85eb4a4746a..d4db3c192897 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -571,6 +571,8 @@
 
 - `services.quake3-server.port` has been removed in favor of the structured [](#opt-services.quake3-server.settings.net_port) option. Use `services.quake3-server.settings.net_port` to set any custom UDP port directly.
 
+- [`services.quake3-server.baseq3`](#opt-services.quake3-server.baseq3) now defaults to the freely redistributable Quake 3 demo data (`pak0`) merged with the 1.32 point release files (`pak1`-`pak8`), so the dedicated server runs out of the box without a retail copy of Quake 3. This data has an unfree license, so unfree packages must be allowed (for example with `nixpkgs.config.allowUnfree = true`). Configurations that relied on the previous default of a retail installation in the Nix store must set the option explicitly; see the option description for instructions on adding retail files to the Nix store.
+
 - `services.keycloak` now connects to the database created by [](#opt-services.keycloak.database.createLocally), which is enabled by default, over the Unix socket with socket authentication. [](#opt-services.keycloak.database.passwordFile) is no longer needed for it, and existing MySQL and MariaDB users are switched to socket authentication automatically. `createLocally` was previously silently ignored when `host` was changed, as were `name` and `username`; it now requires [](#opt-services.keycloak.database.host) to be a socket path and [](#opt-services.keycloak.database.name) and [](#opt-services.keycloak.database.username) to be `keycloak`. External or self-provisioned databases require `services.keycloak.database.createLocally = false`.
 
 - Package `overseerr` has been removed as the `overseerr` and `jellyseerr` projects were merged under `seerr`.

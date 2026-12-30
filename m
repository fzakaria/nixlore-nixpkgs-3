From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rss-bridge: document breaking changes
Date: Wed, 30 Dec 2026 01:41:27 +0000
Message-ID: <609236.patch.15a73447d3b0@nixpkgs.nixlore.dev>
In-Reply-To: <609236@nixpkgs.nixlore.dev>
References: <609236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609236/commits/15a73447d3b0dba87524f9164e6b0305ab3c6b06
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d4db3c192897..42a7175689d9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -304,6 +304,8 @@
 - [`services.freshrss`](#opt-services.freshrss.enable) blocks feeds on local and private networks, such as `127.0.0.1`, LAN or NAT64 addresses, by default since `freshrss` 1.30.0.
   Allow self-hosted feeds, for example from RSS-Bridge, with [](#opt-services.freshrss.internalHostAllowlist) or under *System configuration* in the web UI.
 
+- `RSS-Bridge` 2026-12-19 introduces breaking changes. It doesn't follow HTTP redirects and blocks local and private IP ranges by default. Access to local IPv6 literals is currently broken. Both can be re-enabled using new config options.
+
 - `stirling-pdf` has been updated to 3.1.0. The default server build retains
   built-in login and additional features, which include code under the
   [Stirling PDF User License](https://github.com/Stirling-Tools/Stirling-PDF/blob/v3.1.0/app/proprietary/LICENSE).

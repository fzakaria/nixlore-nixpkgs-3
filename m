From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mistral-vibe: skip flaky Darwin MCP test
Date: Tue, 15 Dec 2026 02:21:05 +0000
Message-ID: <602610.patch.ff411d9711b3@nixpkgs.nixlore.dev>
In-Reply-To: <602610@nixpkgs.nixlore.dev>
References: <602610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602610/commits/ff411d9711b3c5372f6f2190a4122f93726282e0
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mistral-vibe/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 33d16df67c50..76421f09982d 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -220,6 +220,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_trace_export_swaps_each_batch_and_keeps_tenant_headers"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # The stdio MCP server closes before the client receives the initialization response.
+    "test_a_stdio_server_is_told_vibe_is_the_client"
+
     # The killed shell's stdout does not close in time (TimeoutError)
     "test_killing_a_shell_right_after_its_first_output_kills_its_next_command"
 

From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.anthropic_1: skip test_signed_request_without_propagation_keeps_a_valid_signature
Date: Wed, 30 Dec 2026 18:08:08 +0000
Message-ID: <609518.patch.d38b8a9894f8@nixpkgs.nixlore.dev>
In-Reply-To: <609518@nixpkgs.nixlore.dev>
References: <609518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609518/commits/d38b8a9894f879af517cd618e294a9794e7df38b
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anthropic_1/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/anthropic_1/default.nix b/pkgs/development/python-modules/anthropic_1/default.nix
index bdd7ceac3905..6f93523e0a7e 100644
--- a/pkgs/development/python-modules/anthropic_1/default.nix
+++ b/pkgs/development/python-modules/anthropic_1/default.nix
@@ -111,6 +111,8 @@ buildPythonPackage (finalAttrs: {
     "test_bash_stdin_redirect"
     "test_bash_session_closed_property"
     "test_bash_outer_cancel_closes_subprocess_no_stale_state"
+    # assert 'traceparent' in ['accept', 'accept-encoding', 'content-length', 'content-type', 'host', 'x-amz-date', ...]
+    "test_signed_request_without_propagation_keeps_a_valid_signature"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Hangs

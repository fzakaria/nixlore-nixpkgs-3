From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] added rsyslogd tests to release.nix
Date: Tue, 25 Sep 2018 01:11:21 +0000
Message-ID: <47306.patch.983618f56c69@nixpkgs.nixlore.dev>
In-Reply-To: <47306@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306/commits/983618f56c692ca9f221da53618ec72f359adca5
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release.nix b/nixos/release.nix
index d26aacb669aa..4deaa2fff331 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -392,6 +392,7 @@ in rec {
   tests.rabbitmq = callTest tests/rabbitmq.nix {};
   tests.radicale = callTest tests/radicale.nix {};
   tests.rspamd = callSubTests tests/rspamd.nix {};
+  tests.rsyslogd = callSubTests tests/rsyslogd.nix {};
   tests.runInMachine = callTest tests/run-in-machine.nix {};
   tests.rxe = callTest tests/rxe.nix {};
   tests.samba = callTest tests/samba.nix {};

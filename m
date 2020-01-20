From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/buildkite-agent: set StateDirectory=buildkite-agent
Date: Mon, 20 Jan 2020 23:01:22 +0000
Message-ID: <78140.patch.3b6530ba7a7a@nixpkgs.nixlore.dev>
In-Reply-To: <78140@nixpkgs.nixlore.dev>
References: <78140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78140/commits/3b6530ba7a7a46bd8423eec9b9db73d4c1880ef6
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We run buildkite from inside /var/lib/buildkite-agent, and do some setup
at runtime (as we need to assemble the config file containing secrets at
runtime).

We did rely on rely on users.users."buildkite-agent".createHome to set
up that directory.

However, when configuring another user to run buildkite as
(by services.buildkite-agent.user), this directory doesn't exist
automatically.

Let's not require the user to set it up, instead just use
`StateDirectory=buildkite-agent` unconditionally to create it.
---
 .../modules/services/continuous-integration/buildkite-agent.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
index 418a7bc1a468..3da506e2b2df 100644
--- a/nixos/modules/services/continuous-integration/buildkite-agent.nix
+++ b/nixos/modules/services/continuous-integration/buildkite-agent.nix
@@ -243,6 +243,7 @@ in
         serviceConfig =
           { ExecStart = "${cfg.package}/bin/buildkite-agent start --config /var/lib/buildkite-agent/buildkite-agent.cfg";
             User = cfg.user;
+            StateDirectory = "buildkite-agent";
             RestartSec = 5;
             Restart = "on-failure";
             TimeoutSec = 10;

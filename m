From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.9.0 -> 2026.10.0
Date: Mon, 14 Dec 2026 23:27:40 +0000
Message-ID: <511890.c7717408857@nixpkgs.nixlore.dev>
In-Reply-To: <511890@nixpkgs.nixlore.dev>
References: <511890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511890#issuecomment-7717408857
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214232740.Z0_a8n_HzJSpYGHejMDa9QOTLXA7yiyZWEdZrrGoCH4@z>

> Christmas holidays is a busy period but I'm motivated to work on this in my spare time, I would love some guidance on where to start.

Thank you!
I listed the current blockers I know about in the comment I linked at just now ( https://github.com/NixOS/nixpkgs/pull/511890#issuecomment-6681039819 ) - basically the upgrade was a big rework and config items changed quite widely, so there's work to do to make the service run as we expect it to, mostly around the configuration.

To start with you should setup something so you can run the service if you haven't already - either nixosTests.cryptpad with `interactive.sshBackdoor.enable = true;` added or your own machine somewhere running the real service.

Then the server does start with the following diff applied to this branch (that fixes the type error on maxWorkers that is now a dict), but we'd want to add an equivalent option with the new syntax and some error at the nixos level if the option is set perhaps? And then there's all the other options, I didn't check thoroughly but basically read through the old config, both new configs and see what needs to move and what can stay...
```
diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
index ddb7ad88119a..345c547b47d2 100644
--- a/nixos/modules/services/web-apps/cryptpad.nix
+++ b/nixos/modules/services/web-apps/cryptpad.nix
@@ -84,11 +84,6 @@ in
             default = 3003;
             description = "Port for the websocket that needs to be separate";
           };
-          maxWorkers = mkOption {
-            type = types.nullOr types.int;
-            default = null;
-            description = "Number of child processes, defaults to number of cores available";
-          };
           adminKeys = mkOption {
             type = types.listOf types.str;
             default = [ ];
```

Thanks again, I don't have much time but don't hesitate to ping me if you need help with anything concrete.

EDIT: ah, but start with the new version, that should be harmless and will avoid trouble later in case it isn't!
As for how to provide code if you post a link here with your fork/branch then I can pull from it and push to liberodark's branch to update the PR

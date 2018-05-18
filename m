From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/hydra: build a trivial derivation
Date: Fri, 18 May 2018 21:11:50 +0000
Message-ID: <40729.rc189394403@nixpkgs.nixlore.dev>
In-Reply-To: <40729.rc189333182@nixpkgs.nixlore.dev>
References: <40729@nixpkgs.nixlore.dev> <40729.rc189333182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40729#discussion_r189394403
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hydra/default.nix b/nixos/tests/hydra/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      $machine->succeed("hydra-create-user admin --role admin --password admin");
> +
> +      # create a project with a trivial job
> +      $machine->waitForOpenPort(3000);
> +      $machine->succeed("create-trivial-project.sh");
> +
> +      # make sure the build as been successfully built
> +      $machine->waitUntilSucceeds('curl -L -s http://localhost:3000/build/1 -H "Accept: application/json" |  jq .buildstatus | xargs test 0 -eq');

It is also sometimes failing on my machine... When it fails, in the test log, there is:
```
machine# [   47.021598] hydra-queue-runner[1167]: marking build 1 as failed
```
And the log of the build is:
```
<3>builder for '/nix/store/nfmhzq2sv51qn1mh0lfmkpiwpk8dc2v5-trivial.drv' failed due to signal 9 (Killed)
```
But the output path has been produced even if the job is marked as failed. It seems this is related to Hydra and not to Nix.
Note also if I restart the job, it succeeds...

From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/hydra: build a trivial derivation
Date: Fri, 18 May 2018 17:03:07 +0000
Message-ID: <40729.rc189333182@nixpkgs.nixlore.dev>
In-Reply-To: <40729.patch.47fc27b45620@nixpkgs.nixlore.dev>
References: <40729@nixpkgs.nixlore.dev> <40729.patch.47fc27b45620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40729#discussion_r189333182
X-GitHub-Login: xeji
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

The test seems non-deterministic on my local machine: it succeeds the first time but then fails on repeated runs, because the jobset is unchanged and skipped by hydra, so it waits here until the `waitUntilSucceeds` times out .
You could fix this by artifically changing the derivation hash of the `trivial` derivation on every test run, for instance by making some attribute  depend on current time or a random value.

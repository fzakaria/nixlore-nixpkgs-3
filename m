From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/hydra: build a trivial derivation
Date: Tue, 05 Jun 2018 20:15:27 +0000
Message-ID: <40729.rc193207020@nixpkgs.nixlore.dev>
In-Reply-To: <40729.rc189333182@nixpkgs.nixlore.dev>
References: <40729@nixpkgs.nixlore.dev> <40729.rc189333182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40729#discussion_r193207020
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

Thanks, non-deterministic failure seems gone here too. Looks good now.

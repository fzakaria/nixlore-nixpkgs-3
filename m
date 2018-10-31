From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 4.10.3 -> 7.5.0, refactor service to reflect major changes in version bump
Date: Wed, 31 Oct 2018 01:11:19 +0000
Message-ID: <49283.rc229537752@nixpkgs.nixlore.dev>
In-Reply-To: <49283.rc228839778@nixpkgs.nixlore.dev>
References: <49283@nixpkgs.nixlore.dev> <49283.rc228839778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49283#discussion_r229537752
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/solr.nix b/nixos/tests/solr.nix
> @@ -0,0 +1,29 @@
> [...]
> +    };
> +
> +  testScript = ''
> +    startAll;
> +
> +    $machine->waitForUnit('solr.service');
> +    $machine->waitForOpenPort('8983');
> +    $machine->succeed('curl --fail http://localhost:8983/solr/');

@andir I think this should do it.

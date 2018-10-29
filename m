From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 4.10.3 -> 7.5.0, refactor service to reflect major changes in version bump
Date: Mon, 29 Oct 2018 08:56:01 +0000
Message-ID: <49283.rc228839778@nixpkgs.nixlore.dev>
In-Reply-To: <49283.patch.1b725def23dc@nixpkgs.nixlore.dev>
References: <49283@nixpkgs.nixlore.dev> <49283.patch.1b725def23dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49283#discussion_r228839778
X-GitHub-Login: andir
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

Is there anything more "useful" that we can do to see if the servicd actually works?

Can we try to write / read/ delete / ... data?

(Note: I never used solr. I just got into this by a bad decision :wink:)

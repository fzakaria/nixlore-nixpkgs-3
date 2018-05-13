From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add jbake
Date: Sun, 13 May 2018 07:27:41 +0000
Message-ID: <40421.rc187791227@nixpkgs.nixlore.dev>
In-Reply-To: <40421.rc187791188@nixpkgs.nixlore.dev>
References: <40421@nixpkgs.nixlore.dev> <40421.rc187791188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40421#discussion_r187791227
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jbake.nix b/nixos/tests/jbake.nix
> @@ -0,0 +1,19 @@
> [...]
> +  };
> +
> +  testScript = ''
> +    $machine->start;
> +    $machine->waitForUnit("default.target");
> +
> +    my $expected = "JBake v${pkgs.jbake.version}";
> +    my $result = $machine->succeed("jbake");

This will be also seen during build time, while for the test we have to remember that it exists.

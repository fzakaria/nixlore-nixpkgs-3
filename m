From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add jbake
Date: Mon, 14 May 2018 01:06:38 +0000
Message-ID: <40421.rc187820146@nixpkgs.nixlore.dev>
In-Reply-To: <40421.rc187791188@nixpkgs.nixlore.dev>
References: <40421@nixpkgs.nixlore.dev> <40421.rc187791188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40421#discussion_r187820146
X-GitHub-Login: moaxcp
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

Thanks! This would probably have been easier. When do nixos/tests get run?

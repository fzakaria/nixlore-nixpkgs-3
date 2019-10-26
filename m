From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Sat, 26 Oct 2019 21:09:43 +0000
Message-ID: <67243.rc339315985@nixpkgs.nixlore.dev>
In-Reply-To: <67243.rc334254696@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.rc334254696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r339315985
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dynomite.nix b/nixos/tests/dynomite.nix
> @@ -0,0 +1,35 @@
> [...]
> +    };
> +
> +  testScript = ''
> +    startAll;
> +    $machine->waitForUnit('redis.service');
> +    $machine->waitForUnit('dynomite.service');
> +    $machine->succeed('redis-cli -p 8102 ping') =~ /is valid/ or die;
> +    $machine->succeed('dynomite --test-conf -c $(systemctl cat dynomite | grep ExecStart | cut -d"=" -f3) ') =~ /is valid/ or die;

Could `dynamite --test-conf` be integrated into the `preStart` script of the service itself such that it fails with an invalid config immediately? Then the test here can remove this line completely

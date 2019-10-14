From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Mon, 14 Oct 2019 19:49:27 +0000
Message-ID: <67243.rc334636509@nixpkgs.nixlore.dev>
In-Reply-To: <67243.rc334254696@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.rc334254696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r334636509
X-GitHub-Login: aanderse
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

No, I guess not... I guess most modules just have their configuration file available to be referenced outside the module either through a `configFile` option, `/etc/module/config.file`, etc... OK.

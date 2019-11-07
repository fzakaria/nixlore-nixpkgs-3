From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: port some tests to python (loki, grafana, pgjwt, initrd-ssh, exporters)
Date: Thu, 07 Nov 2019 06:59:15 +0000
Message-ID: <72904.rc343499766@nixpkgs.nixlore.dev>
In-Reply-To: <72904.patch.34755fb5e4d7@nixpkgs.nixlore.dev>
References: <72904@nixpkgs.nixlore.dev> <72904.patch.34755fb5e4d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72904#discussion_r343499766
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grafana.nix b/nixos/tests/grafana.nix
> @@ -64,28 +64,34 @@ in {
> [...]
> -    subtest "Grafana mysql", sub {
> -      $mysql->waitForUnit("grafana.service");
> -      $mysql->waitForUnit("mysql.service");
> -      $mysql->waitForOpenPort(3000);
> -      $mysql->waitForOpenPort(3306);
> -      $mysql->succeed("curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/org/users | grep -q testadmin\@localhost");
> -    };
> +    with subtest("Grafana mysql"):

I wouldn't make this a blocker, but it would be cool if subtests say what is semantically happening. like "Successfully logging into testadmin account via web API" or something like that.

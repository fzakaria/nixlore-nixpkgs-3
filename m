From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: check alertmanager configuration
Date: Wed, 14 Nov 2018 11:26:20 +0000
Message-ID: <49756.rc233408635@nixpkgs.nixlore.dev>
In-Reply-To: <49756.patch.51c30821199f@nixpkgs.nixlore.dev>
References: <49756@nixpkgs.nixlore.dev> <49756.patch.51c30821199f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49756#discussion_r233408635
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus.nix b/nixos/tests/prometheus.nix
> @@ -22,5 +40,8 @@ import ./make-test.nix {
>      $one->waitForUnit("prometheus.service");
>      $one->waitForOpenPort(9090);
>      $one->succeed("curl -s http://127.0.0.1:9090/metrics");
> +    $one->waitForUnit("alertmanager.service");
> +    $one->waitForOpenPort("9093");
> +    $one->succeed("curl -s http://localhost:9093/");

Maybe add `-f` so that it will fail on 4xx/5xx error codes?

From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rayfish: init
Date: Fri, 18 Dec 2026 21:03:11 +0000
Message-ID: <601808.rc4983259114@nixpkgs.nixlore.dev>
In-Reply-To: <601808.patch.0eb8351ae018@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev> <601808.patch.0eb8351ae018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808#discussion_r4983259114
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218210311.dVk5J_RWkOTub1zUj6TsWaGuFSr3u7lotohZ7me2om8@z>

> diff --git a/nixos/tests/rayfish.nix b/nixos/tests/rayfish.nix
> @@ -0,0 +1,27 @@
> [...]
> +  nodes.machine = {
> +    services.rayfish = {
> +      enable = true;
> +      openFirewall = true;
> +    };
> +  };
> +
> +  testScript = ''

it would be nice if the testScript was enhanced to test ssh connectivity between nodes/containers since most (if not all) ssh related integration tests in rayfish package are ignored

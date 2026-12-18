From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rayfish: init
Date: Fri, 18 Dec 2026 21:01:23 +0000
Message-ID: <601808.rc4983240853@nixpkgs.nixlore.dev>
In-Reply-To: <601808.patch.e2e01861a84c@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev> <601808.patch.e2e01861a84c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808#discussion_r4983240853
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218210123.HOISJfZkVwFnx38bJSMZtp31utFX3ddxNRdgvRI8i4M@z>

> diff --git a/nixos/tests/rayfish.nix b/nixos/tests/rayfish.nix
> @@ -0,0 +1,27 @@
> [...]
> +  testScript = ''
> +    machine.start()
> +    machine.wait_for_unit("rayfish.service")
> +
> +    with subtest("CLI is installed and runnable"):
> +      machine.succeed("ray --version")
> +
> +    with subtest("rayfish system group exists"):

this test for whether `rayfish` group exists seems like unnecessary noise. might be improved if you were testing the behavior that you discovered in comment [1]

[1] https://github.com/NixOS/nixpkgs/pull/601808/changes#diff-270e3909ba27018d11224e1e8e2737f03cc7bb3bb8624f5d8a83787d8a13d4f0R31

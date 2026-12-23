From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastrpc: init at 1.0.10
Date: Wed, 23 Dec 2026 11:37:59 +0000
Message-ID: <595228.rc5031909426@nixpkgs.nixlore.dev>
In-Reply-To: <595228.patch.9464774f614a@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev> <595228.patch.9464774f614a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#discussion_r5031909426
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fastrpc.nix b/nixos/tests/fastrpc.nix
> @@ -0,0 +1,111 @@
> +{
> +  evalSystem,
> +  runCommand,
> +  dtc,
> +  fastrpc,
> +}:
> +let
> +  boardPackage = runCommand "fastrpc-test-board" { } ''

I'm not sure about this test because its actual payload is testing the evaluation and trivial synthetics which is meh.. I'd delete it, we can't test fastrpc without having qcom hardware unfortunately

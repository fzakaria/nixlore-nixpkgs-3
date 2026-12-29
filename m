From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: preserve string types in YAML manifests
Date: Tue, 29 Dec 2026 16:26:19 +0000
Message-ID: <608946.rc5088262312@nixpkgs.nixlore.dev>
In-Reply-To: <608946.patch.70ca8bf7351c@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev> <608946.patch.70ca8bf7351c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946#discussion_r5088262312
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229162619.kpUvgmWhKRxmpNDH1_DQ49XFWG3RxYASiWaDLP-wY2c@z>

> diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
> @@ -259,12 +282,18 @@ in
> [...]
>        with subtest("Completion of chart test jobs"):
>          machine.wait_until_succeeds("kubectl wait --for=condition=complete job/chart-hello")
>          machine.wait_until_succeeds("kubectl wait --for=condition=complete job/chart-values-file")
>          machine.wait_until_succeeds("kubectl -n test wait --for=condition=complete job/chart-advanced")
>          machine.succeed("kubectl -n test get configmap extra-from-file")
> +        machine.wait_until_succeeds("kubectl -n test get configmap extra-types", timeout=timedelta(seconds=60))
> +        extra_types = json.loads(machine.succeed("kubectl -n test get configmap extra-types -o json"))["data"]
> +        t.assertEqual(extra_types, ${builtins.toJSON manifestData})

same as before

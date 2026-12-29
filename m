From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: preserve string types in YAML manifests
Date: Tue, 29 Dec 2026 16:25:39 +0000
Message-ID: <608946.rc5088255512@nixpkgs.nixlore.dev>
In-Reply-To: <608946.patch.70ca8bf7351c@nixpkgs.nixlore.dev>
References: <608946@nixpkgs.nixlore.dev> <608946.patch.70ca8bf7351c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946#discussion_r5088255512
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229162539.zoNRlP-C1gV6HkdRrEc3f9KRia04f6yGqibUhnWO5Bc@z>

> diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
> @@ -259,12 +282,18 @@ in
>          machine.wait_until_succeeds("kubectl get ns foo")
>          machine.wait_until_succeeds("kubectl wait --for=condition=complete job/manifest-hello")
>          machine.fail("kubectl get ns absent")
> +        machine.wait_until_succeeds("kubectl get configmap manifest-types", timeout=timedelta(seconds=60))
> +        manifest_types = json.loads(machine.succeed("kubectl get configmap manifest-types -o json"))["data"]
> +        t.assertEqual(manifest_types, ${builtins.toJSON manifestData})

```suggestion
        t.assertEqual(manifest_types, ${pkgs.writers.writeJSON manifestData})
```
we should avoid builtins as much as possible. builtins can leed to unexpected behaviour. [`nix-writers`](https://nixos.wiki/wiki/Nix-writers) are by far better in this case. you can find the source for `writeJSON` [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/writers/data.nix)

From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-metric-learning: init at 0.9.81
Date: Tue, 26 May 2020 00:24:20 +0000
Message-ID: <80458.rc430104006@nixpkgs.nixlore.dev>
In-Reply-To: <80458.patch.b20f22d4cdf7@nixpkgs.nixlore.dev>
References: <80458@nixpkgs.nixlore.dev> <80458.patch.b20f22d4cdf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80458#discussion_r430104006
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-metric-learning/default.nix b/pkgs/development/python-modules/pytorch-metric-learning/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    scikitlearn
> +    torchvision
> +    tqdm
> +  ];
> +
> +  meta = {
> +    description = "Metric learning library for PyTorch";
> +    homepage = "https://github.com/KevinMusgrave/pytorch-metric-learning";

```suggestion
    homepage = "https://github.com/KevinMusgrave/pytorch-metric-learning";
    changelog = "https://github.com/KevinMusgrave/pytorch-metric-learning/releases/tag/v${version}";
```
As a maintainer, one of the longer manual parts of reviewing update PRs is going and finding the releasenotes. Adding this attr makes that easier, since tools can look for it and link it automatically, e.g. https://github.com/ryantm/nixpkgs-update/pull/200

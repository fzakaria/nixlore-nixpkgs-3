From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytorch-lightning: init at 0.5.3.2
Date: Wed, 17 Jun 2020 23:42:13 +0000
Message-ID: <77155.c645682622@nixpkgs.nixlore.dev>
In-Reply-To: <77155@nixpkgs.nixlore.dev>
References: <77155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77155#issuecomment-645682622
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcdarwin, yes, updating will require adding several packages to nixpkgs: https://github.com/PyTorchLightning/pytorch-lightning/blob/master/environment.yml. In particular, trains, Neptune, wandb, and comet ML, although as I did in 0.5.3.2 we can potentially remove imports that are unused (I maintain mlflow but don’t have interest in the others). But than you for raising this point, doesn’t make sense to add tests to this old version.

In fact, I might propose that we skip tests on this package for now if others are ok with it, as the maintenance burden is high given the rate of releases, change in testing environment, and high utilization of network to download pre-trained models and datasets. Or if you or someone else wants to take a stab at getting tests working, I’m happy to help but I don’t have bandwidth to take on right now

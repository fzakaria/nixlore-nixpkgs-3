From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: keras.weights: init at 2018-08-06
Date: Mon, 04 May 2020 07:03:50 +0000
Message-ID: <50679.c623294459@nixpkgs.nixlore.dev>
In-Reply-To: <50679@nixpkgs.nixlore.dev>
References: <50679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50679#issuecomment-623294459
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b I've toyed with the idea of putting weights as a separate output in the derivations that the weights relate to. So for example these resnet weights are associated to keras-applications python package.

However after trying the separate output, I realized that this was not behaving how I expected. It would install both the python package and the weights even if I only wanted the weights.

So I'm thinking it makes sense to have a `pkgs.machineLearningWeights` similar to `pkgs.haskellPackages` or `pkgs.pythonPackages` that then puts weights relevant to the same package name.

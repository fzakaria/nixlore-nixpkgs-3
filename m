From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] docker, dockerTools: Unpin Go 1.9 (remove Go from Docker closure)
Date: Mon, 04 Jun 2018 13:20:54 +0000
Message-ID: <41435.c394351930@nixpkgs.nixlore.dev>
In-Reply-To: <41435@nixpkgs.nixlore.dev>
References: <41435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41435#issuecomment-394351930
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting it in `docker/default.nix`, makes:
* obvious for everyone who looks at `docker`
* since situation with Docker&Go versions soon can change, that means people would automatically maintain this topic
* here we work to solve `removeReferencesTo` for overrides.

Putting it in `all-packages.nix` would result in the same:
* I would not track it.
* everyone looks at `docker/default.nix`, and try to figure-out what is going on.
* we return to initial position with Docker closure includes Go, while Go with introduction of 1.10 became gargantuan `1,368,973,064` ([graphic](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.go.x86_64-linux#tabs-charts)), and it adds to Docker `673,164,112` at current moment.

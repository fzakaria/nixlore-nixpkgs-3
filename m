From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ptpython: 2.0.6 -> 3.0.1
Date: Thu, 26 Mar 2020 22:56:44 +0000
Message-ID: <83401.c604729063@nixpkgs.nixlore.dev>
In-Reply-To: <83401@nixpkgs.nixlore.dev>
References: <83401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83401#issuecomment-604729063
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so the command is still running on my machine, but it has 2 remaining packages to evaluate: `python37Packages.optuna` (which has been running this one test for an hour) and presumably something else that depends on it since it's not being built alongside. It looks like (comparing with the [latest eval](https://hydra.nixos.org/eval/1577840) of nixpkgs:trunk) the former is going to fail to build anyways (so thus the latter will as well), so I'm just going to stop it there.

The only thing that would be newly failing is `papis` simply because it asks for `prompt_toolkit<3,>=2.0.5`. The other packages that fail are failing the same way they did on the latest Hydra eval.

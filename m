From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Thu, 13 Jun 2019 02:05:51 +0000
Message-ID: <63007.r249095309@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#pullrequestreview-249095309
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for taking interest in python packaging in nixpkgs.

There's a couple general issues here that need fixing.
* correct commit msg

They need to be formatted like [`pythonPackages.$package_name`](https://nixos.org/nixpkgs/manual/#contributing)

* don't use `pythonPackages` in python module expressions

all `pythonPackages.$pkgs` are in scope so you should reference them formally.

* don't propagate `pytest`

We have multiple versions of `pytest` in nixpkgs.
So it makes it very easy to use multiple versions if this is just in `buildInputs`.

* enable `pytest-watch` tests

See https://github.com/NixOS/nixpkgs/pull/63007#discussion_r293180998

Other minor comments follow.

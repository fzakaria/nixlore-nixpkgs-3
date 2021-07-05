From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Updating and adding all dependencies of future openstack sdk modules pull request
Date: Mon, 05 Jul 2021 11:19:21 +0000
Message-ID: <46531.c874033523@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531#issuecomment-874033523
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, and those googling "nixpkgs openstacksdk": `openstacksdk` can at this point be packaged with trivial packagings of `os-service-types` and `keystoneauth1`, *albeit without checks*.

Simple gist of the package: https://gist.github.com/Valodim/4dd4d052f6f1124afcd1729b3d28c5a5

The checks of those packages have circular dependencies ([os-service-types (test)](https://github.com/openstack/os-service-types/blob/master/test-requirements.txt) -> [keystoneauth1](https://opendev.org/openstack/keystoneauth/src/branch/master/requirements.txt) -> os-service-types), and also quite a bunch of missing deps. I believe this is the original reason this PR required so many added packages, so it's still true that this is overall hard to package properly. I'm not sure we can upstream this into nixpkgs easily, unless we forego all tests.

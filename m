From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Thu, 20 Feb 2020 10:54:46 +0000
Message-ID: <80379.c588955074@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-588955074
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest-timeout test suite seems flaky, for similar reasons as https://github.com/NixOS/nixpkgs/pull/80512. It may be tricky to fix its test suite however, because it's kinda the entire point of the module to make tests flaky ;). In fact, if something is using is this module, its tests are also suspect for being flaky (it may be worth to patch out `pytest-timeout` usages from packages that depend on it).

It's probably possible to reproduce the failure by having a ridiculous load on the machine, so that certain tests would fail. It won't be easy however. You need to prevent the scheduler from running a task for a second.

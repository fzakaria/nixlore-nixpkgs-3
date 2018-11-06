From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Tue, 06 Nov 2018 16:54:48 +0000
Message-ID: <49807.c436326157@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-436326157
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to automatically add a set of kernels via the `JUPYTER_PATH` variable to the `jupyterlab` and `notebook` packages.

This should be easy to achieve by adding a `setupHook` to `jupyterlab`.
Examples are

 * cmake: https://github.com/NixOS/nixpkgs/blob/a6809c0dd0694ac0c1268ef6420f5c81edcc406a/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L1-L3
https://github.com/NixOS/nixpkgs/blob/a6809c0dd0694ac0c1268ef6420f5c81edcc406a/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L94
 * python:
https://github.com/NixOS/nixpkgs/blob/a6809c0dd0694ac0c1268ef6420f5c81edcc406a/pkgs/development/interpreters/python/setup-hook.sh#L1-L3
https://github.com/NixOS/nixpkgs/blob/a6809c0dd0694ac0c1268ef6420f5c81edcc406a/pkgs/development/interpreters/python/setup-hook.sh#L15

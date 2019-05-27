From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: Increase individual test timeout to prevent hydra failures
Date: Mon, 27 May 2019 19:54:58 +0000
Message-ID: <62128.c496294907@nixpkgs.nixlore.dev>
In-Reply-To: <62128@nixpkgs.nixlore.dev>
References: <62128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62128#issuecomment-496294907
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests itself are not the problem but the over commitment of the Hydra build machines causes the problem. The tests run on full CPU load, which is fine when the CPUs attributed to the build job are fully available. When I run the build (including tests) on my local machines the tests take hardly take any longer than the build phase.

The tests itself ensure that the package is fully compatible with MPI and the underlying blas library and as such I would prefer to leave them on. There are some subtleties with integer sizes in Fortran that would not show up when code is compiled but leads to a crash once the code is run.

Turning off parallel building might actually defuse the problem. Is it possible to turn off parallel building only for the check phase?

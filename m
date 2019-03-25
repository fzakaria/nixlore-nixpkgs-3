From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Mon, 25 Mar 2019 21:17:03 +0000
Message-ID: <58147.c476380902@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-476380902
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be because you move `.bazelrc` into `bazel_src` and then run the tests from outside it, so the tests don't pick up `.bazelrc`, which is necessary for the bazel build to pick up the right flags from nix.

Good point. I'll check this. I thought that I was copying the `.bazelrc` along for the ride and then `cd ./bazel_src` would make it available. I'll try to debug.

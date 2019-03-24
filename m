From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc testsuite fails on hydra
Date: Sun, 24 Mar 2019 00:44:46 +0000
Message-ID: <58112.c475917486@nixpkgs.nixlore.dev>
In-Reply-To: <58112@nixpkgs.nixlore.dev>
References: <58112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58112#issuecomment-475917486
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I just cherry-picked 341aeb8cf3d295342276fdc8e93ff77761b2dcb8 onto one of my `release-19.03` tracking branches and deployed my personal Hydra with it and the build [seems fine](https://hydra.mbosch.me/build/1063).

Also, the [latest ldc build on master](https://hydra.nixos.org/build/91118277) seems to [pass again](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.ldc.x86_64-linux). I assume that the broken test is somehow related to one of the Hydra builders (had a similar issue when debugging broken `dlib` builds that weren't reproducible locally) such as a missing hardware feature.

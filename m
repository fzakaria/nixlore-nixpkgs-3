From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: dont include cudatoolkit unless cudaSupport is used
Date: Thu, 19 Oct 2017 13:08:26 +0000
Message-ID: <30548.c337902244@nixpkgs.nixlore.dev>
In-Reply-To: <30548@nixpkgs.nixlore.dev>
References: <30548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30548#issuecomment-337902244
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to run this:
```
nix-build -E 'with import <nixpkgs> { system = "x86_64-darwin"; }; python.pkgs.tensorflow.override { cudaSupport = false; }'
```
and it fails with:
```
error: Package ‘cudatoolkit-8.0.61’ in /home/abbradar/nixpkgs/pkgs/development/compilers/cudatoolkit/default.nix:125 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
But I don't see where does that `cudatoolkit` evaluation come from. When I run it on `x86_64-linux`, there is no mention of `cudatoolkit` in the resulting `.drv`. Any ideas?

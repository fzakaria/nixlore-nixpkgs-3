From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker support
Date: Sat, 19 Oct 2013 05:21:40 +0000
Message-ID: <1088.c26643754@nixpkgs.nixlore.dev>
In-Reply-To: <1088@nixpkgs.nixlore.dev>
References: <1088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-26643754
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just getting started with Nix, so my knowledge is limited, but I'm also interested in a Nix and Docker combo.

Regarding the Linux 3.8 kernel: shlevy's comment in the this [discussion](https://github.com/NixOS/nixos/issues/157#issuecomment-17435563), a NixOS ISO with the "newest" Linux kernel is [http://hydra.nixos.org/jobset/nixos/trunk#tabs-jobs](available on Hydra).

First question: We can't use that ISO? Install that NixOS, then install Docker on it. This way, each Docker container uses a sandboxed NixOS.

I am on 32-bit Xubuntu 13.10 currently, so I can't install Docker. Docker requires 64-bit OS, and Ubuntu 13.10 isn't officially supported yet (no sure if latter is important).

Second question: How is using NixOS different from using [Nix Docker image]https://index.docker.io/u/zefhemel/nix/)? It uses Bash and Nix, but it should still be a pure build environment. Programs in a Docker container can't reference files outside the container, right?

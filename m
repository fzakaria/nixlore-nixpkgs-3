From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boost fiber: compile error stray '\357' in program
Date: Sat, 29 Sep 2018 19:46:33 +0000
Message-ID: <47537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47537
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[nix-shell:~/dev/cpp/fiber/examples]$ g++ ping_pong.cpp 
In file included from include/boost/fiber/algo/work_stealing.hpp:26:0,
                 from include/boost/fiber/all.hpp:13,
                 from ping_pong.cpp:12:
include/boost/fiber/detail/context_spmc_queue.hpp:1:1: error: stray ‘\357’ in program
include/boost/fiber/detail/context_spmc_queue.hpp:1:2: error: stray ‘\273’ in program
include/boost/fiber/detail/context_spmc_queue.hpp:1:3: error: stray ‘\277’ in program



### Steps to reproduce

nix-shell -p boost
g++ ping_pong.cpp

When I download boost from their homepage, compile boost myself and then compile examples in fiber, all works as expected.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.12, NixOS, 18.09.git.dd3090f (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(milan): `"nixos-17.03pre96925.1c50bdd"`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47537

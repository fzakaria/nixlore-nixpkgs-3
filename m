From: "currymj" <currymj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: wrong compiler?
Date: Thu, 08 Feb 2018 00:31:33 +0000
Message-ID: <34135.c363960684@nixpkgs.nixlore.dev>
In-Reply-To: <34135@nixpkgs.nixlore.dev>
References: <34135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34135#issuecomment-363960684
X-GitHub-Login: currymj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, no, I was just using julia from nixpkgs.

However, if I build an FHS-compatible env with only `zlib`, and download the generic Julia binary from their site, the problem actually does disappear.
```
julia-minimal-chrootenv:curry@nixos:~$ Downloads/julia-d386e40c17/bin/julia test.jl
ERROR: LoadError: test
Stacktrace:
 [1] error(::String) at ./error.jl:21
 [2] include_from_node1(::String) at ./loading.jl:576
 [3] include(::String) at ./sysimg.jl:14
 [4] process_options(::Base.JLOptions) at ./client.jl:305
 [5] _start() at ./client.jl:371
while loading /home/curry/test.jl, in expression starting on line 1
```
to make the nix shell:
```
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
name = "julia-minimal";
targetPkgs = pkgs: (
with pkgs; [ zlib ]
);
}).env
```

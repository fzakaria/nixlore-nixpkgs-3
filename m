From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml compiler suite executables fail to load unix.cma
Date: Wed, 07 Oct 2015 16:40:57 +0000
Message-ID: <10265.c146257461@nixpkgs.nixlore.dev>
In-Reply-To: <10265@nixpkgs.nixlore.dev>
References: <10265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10265#issuecomment-146257461
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Cannot reproduce. I tried the following on fedora with the unstable channel and NixOS 15.09: 
1. install (`nix-env -i`) OCaml-4.02;
2. start a `nix-shell` with Coq, OCaml-4.01 and corresponding camlp5;
3. run the commands you’ve given (`ocaml unix.cma` and `camlp5 -I $(ocamlc -where) unix.cma`)

Everything works without error. Have you got any more hint?

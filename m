From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 13:21:44 +0000
Message-ID: <34916.c365264763@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365264763
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was with

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 18.03pre127302.e860b651d6e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0pre5889_c287d731`
 - channels(root): `"nixos-17.09.2987.59890bb1351"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

building nixpkgs b1ba405c3c4555f18fd22c2de0cc1ccdb4d19073; the result was that xz is apparently not deterministic (seems to vary depending on whether the sandbox is used or not. I also tried with the sandbox off, which produced the same output as the binary cache).

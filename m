From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2nix: old/wrong/missing dependency?
Date: Sun, 19 Nov 2017 17:43:37 +0000
Message-ID: <30887.c345535233@nixpkgs.nixlore.dev>
In-Reply-To: <30887@nixpkgs.nixlore.dev>
References: <30887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30887#issuecomment-345535233
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the source repo:

> Tested only with pip==1.5.6.

This version dependency on a 3.5 year old `pip` is the cause of the issue, and the [breaking change](https://github.com/pypa/pip/commit/767d11e49cb916e2d4637421d524efcb8d02ae8d) happened just a few months after that release.

This bug and its fix should be tracked in the upstream package. The package will likely remain broken until an upstream fix is made. In the mean time, the nixpkgs manual lists a few [alternate options](https://nixos.org/nixpkgs/manual/#tools).

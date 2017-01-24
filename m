From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Tue, 24 Jan 2017 23:11:50 +0000
Message-ID: <21495.c274969627@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-274969627
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PierreR, one crucial detail is to have `pkgs.stack` and `ghc.intero` to be added _to build inputs of your derivation_.

In contrast, the way you define and use `ghc-env.nix`:
1. lacks the project-specific GHC context
2. is non-local, and hence does indeed require global installation (and the inevitable re-installation!)

From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLD linker does not have required nixpkgs wrapper script and flags
Date: Wed, 01 May 2019 01:44:03 +0000
Message-ID: <24744.c488172404@nixpkgs.nixlore.dev>
In-Reply-To: <24744@nixpkgs.nixlore.dev>
References: <24744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24744#issuecomment-488172404
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Otherwise, without anything actionable I think this can be closed?

@matthewbauer The actionable part from the issue description was:

> Executables that it produces have entries in `lld` being `not found` (rpaths are missing).
> But `lld` currently doesn't have such a wrapper [that fixes the rpaths].

Concretely, we want to be able to:

* Use a nix-provided `lld` in `nix-build` and `nix-shell` to link executables, also on non-NixOS platforms like Ubuntu
  * `nix-shell` support means it should work without sandbox, without `lld` picking up some global paths that it has hardcoded; it should be patched or wrapped to not do that, like binutils `ld` is
* Use lld for general nix builds of specific or all packages (`lddClang` sounds like it does exactly that)

If your `lldClang` env fixes all those points, then this can be closed; if it does not fix/wrap/patch `lld` so that the nix-shell-on-Ubuntu use case works, then we still have to do that.

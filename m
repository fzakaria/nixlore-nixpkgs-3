From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: preserve layers ordering at image repacking
Date: Sat, 16 Feb 2019 00:36:40 +0000
Message-ID: <55859.c464262724@nixpkgs.nixlore.dev>
In-Reply-To: <55859@nixpkgs.nixlore.dev>
References: <55859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55859#issuecomment-464262724
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice. Thank you :)

> On Feb 15, 2019, at 18:57, lewo <notifications@github.com> wrote:
>
> This patch preserves the ordering of layers of a parent image when the
> new image is packed.
>
> It is currently not the case: layers are stacked in the reverse order.
>
> Fixes #55290
>
> Things done
>
> It seems to fix the associated issues.
>
>  Tested using sandboxing (nix.useSandbox on NixOS, or option sandbox in nix.conf on non-NixOS)
> Built on platform(s)
>  NixOS
>  macOS
>  other Linux distributions
>  Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)
>  Tested compilation of all pkgs that depend on this change using nix-shell -p nox --run "nox-review wip"
>  Tested execution of all binary files (usually in ./result/bin/)
>  Determined the impact on package closure size (by running nix path-info -S before and after)
>  Assured whether relevant documentation is up to date
>  Fits CONTRIBUTING.md.
> cc @grahamc
>
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/55859
>
> Commit Summary
>
> dockerTools.buildImage: preserve layers ordering at image repacking
> File Changes
>
> M pkgs/build-support/docker/default.nix (2)
> Patch Links:
>
> https://github.com/NixOS/nixpkgs/pull/55859.patch
> https://github.com/NixOS/nixpkgs/pull/55859.diff
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.

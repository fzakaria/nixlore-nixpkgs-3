From: "pesterhazy" <pesterhazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sqldiff: init at 3.33.0
Date: Sun, 22 Sep 2019 06:53:19 +0000
Message-ID: <69112.c533855110@nixpkgs.nixlore.dev>
In-Reply-To: <69112@nixpkgs.nixlore.dev>
References: <69112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69112#issuecomment-533855110
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t remember anything about lowPrio, feel free to remove it

On Thu 19. Sep 2019 at 20:13, Daniel Schaefer <notifications@github.com>
wrote:

> Motivation for this change
>
> It's part of the SQLite tools: https://www.sqlite.org/download.html,
> https://www.sqlite.org/sqldiff.html
> and can be built from the sources that we already have.
> It generates SQL statements that represent the difference of two SQLite
> databases.
>
> @pesterhazy <https://github.com/pesterhazy> why did you add lowPrio to
> the sqlite-analyzer package?
> It's not included in any other derivation, right?
> Things done
>
>    - Tested using sandboxing (nix.useSandbox
>    <http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox> on
>    NixOS, or option sandbox in nix.conf
>    <http://nixos.org/nix/manual/#sec-conf-file> on non-NixOS)
>    - Built on platform(s)
>       - NixOS
>       - macOS
>       - other Linux distributions
>    - Tested via one or more NixOS test(s) if existing and applicable for
>    the change (look inside nixos/tests
>    <https://github.com/NixOS/nixpkgs/blob/master/nixos/tests>)
>    - Tested compilation of all pkgs that depend on this change using nix-shell
>    -p nix-review --run "nix-review wip"
>    - Tested execution of all binary files (usually in ./result/bin/)
>    - Determined the impact on package closure size (by running nix
>    path-info -S before and after)
>    - Ensured that relevant documentation is up to date
>    - Fits CONTRIBUTING.md
>    <https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md>.
>
> ------------------------------
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/69112
> Commit Summary
>
>    - sqldiff: init at 3.28.0
>
> File Changes
>
>    - *D* pkgs/development/libraries/sqlite/analyzer.nix
>    <https://github.com/NixOS/nixpkgs/pull/69112/files#diff-0> (31)
>    - *A* pkgs/development/libraries/sqlite/tools.nix
>    <https://github.com/NixOS/nixpkgs/pull/69112/files#diff-1> (43)
>    - *M* pkgs/top-level/all-packages.nix
>    <https://github.com/NixOS/nixpkgs/pull/69112/files#diff-2> (4)
>
> Patch Links:
>
>    - https://github.com/NixOS/nixpkgs/pull/69112.patch
>    - https://github.com/NixOS/nixpkgs/pull/69112.diff
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/69112?email_source=notifications&email_token=AAAZ6WDAQEF3GKWCBCILRUDQKO6MZA5CNFSM4IYONAUKYY3PNVWWK3TUL52HS4DFUVEXG43VMWVGG33NNVSW45C7NFSM4HMPUJBA>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAAZ6WEESL7FHY4W7XVNQ6LQKO6MZANCNFSM4IYONAUA>
> .
>

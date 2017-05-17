From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mikutter: new package
Date: Wed, 17 May 2017 18:15:12 +0000
Message-ID: <25852.c302180502@nixpkgs.nixlore.dev>
In-Reply-To: <25852@nixpkgs.nixlore.dev>
References: <25852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25852#issuecomment-302180502
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things:

1 - Put every logical change in a separate commit. As I have noted, you
modified pthread-stubs too; it deserves a commit for himself alone

2 - The format for new packages/expressions is "<name of software>: init at
<version>", and for updates is "<name of software>: <old version> -> <new
version>".

2017-05-17 7:11 GMT-03:00 midchildan <notifications@github.com>:

> Motivation for this change Things done
>
>    - Tested using sandboxing
>    (nix.useSandbox
>    <http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox> on
>    NixOS,
>    or option build-use-sandbox in nix.conf
>    <http://nixos.org/nix/manual/#sec-conf-file>
>    on non-NixOS)
>    - Built on platform(s)
>       - NixOS
>       - macOS
>       - Linux
>    - Tested compilation of all pkgs that depend on this change using nix-shell
>    -p nox --run "nox-review wip"
>    - Tested execution of all binary files (usually in ./result/bin/)
>    - Fits CONTRIBUTING.md
>    <https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md>.
>
> ------------------------------
> ------------------------------
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/25852
> Commit Summary
>
>    - mikutter: new package
>
> File Changes
>
>    - *A* pkgs/applications/networking/instant-messengers/mikutter/Gemfile
>    <https://github.com/NixOS/nixpkgs/pull/25852/files#diff-0> (37)
>    - *A* pkgs/applications/networking/instant-messengers/mikutter/
>    Gemfile.lock <https://github.com/NixOS/nixpkgs/pull/25852/files#diff-1>
>    (104)
>    - *A* pkgs/applications/networking/instant-messengers/mikutter/
>    core/plugin/gtk/Gemfile
>    <https://github.com/NixOS/nixpkgs/pull/25852/files#diff-2> (3)
>    - *A* pkgs/applications/networking/instant-messengers/mikutter/
>    core/plugin/image_file_cache/Gemfile
>    <https://github.com/NixOS/nixpkgs/pull/25852/files#diff-3> (1)
>    - *A* pkgs/applications/networking/instant-messengers/mikutter/
>    core/plugin/photo_support/Gemfile
>    <https://github.com/NixOS/nixpkgs/pull/25852/files#diff-4> (5)
>    - *A* pkgs/applications/networking/instant-messengers/mikutter/
>    core/plugin/uitranslator/Gemfile
>    <https://github.com/NixOS/nixpkgs/pull/25852/files#diff-5> (5)
>    - *A* pkgs/applications/networking/instant-messengers/mikutter/
>    default.nix <https://github.com/NixOS/nixpkgs/pull/25852/files#diff-6>
>    (59)
>    - *A* pkgs/applications/networking/instant-messengers/mikutter/
>    gemset.nix <https://github.com/NixOS/nixpkgs/pull/25852/files#diff-7>
>    (365)
>    - *A* pkgs/applications/networking/instant-messengers/mikutter/
>    shell.nix <https://github.com/NixOS/nixpkgs/pull/25852/files#diff-8>
>    (26)
>    - *A* pkgs/development/libraries/pthread-stubs/default.nix
>    <https://github.com/NixOS/nixpkgs/pull/25852/files#diff-9> (17)
>    - *M* pkgs/top-level/all-packages.nix
>    <https://github.com/NixOS/nixpkgs/pull/25852/files#diff-10> (7)
>
> Patch Links:
>
>    - https://github.com/NixOS/nixpkgs/pull/25852.patch
>    - https://github.com/NixOS/nixpkgs/pull/25852.diff
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/25852>, or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AFrc9nuuskMU4DmdA9177i3F0_we-jR2ks5r6sfegaJpZM4NdptO>
> .
>

From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Erlang CVE-2017-1000385 erlangR{18,19,20}
Date: Fri, 08 Dec 2017 10:54:01 +0000
Message-ID: <32443.c350234774@nixpkgs.nixlore.dev>
In-Reply-To: <32443@nixpkgs.nixlore.dev>
References: <32443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32443#issuecomment-350234774
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sgtm to drop R16 and R17. R16-basho is most likely a dependency of Riak, so
should stay if that’s the case

On Fri, 8 Dec 2017 at 10:46, Andreas Rammhold <notifications@github.com>
wrote:

> Motivation for this change
>
> Closing CVE-2017-1000385 in erlangR{18,19,20}.
>
> We are also carrying versions of R16, R16-basho & R17 around that are no
> longer receiving any kinds of updates as far as I can tell.
>
> It should be considered to remove those or at least mark them as
> unsupported (meta.broken = true, …).
>
> CC maintainers: @the-kenny <https://github.com/the-kenny> @sjmackenzie
> <https://github.com/sjmackenzie> @couchemar <https://github.com/couchemar>
> @gleber <https://github.com/gleber>
> Things done
>
>    - Tested using sandboxing (nix.useSandbox
>    <http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox> on
>    NixOS, or option build-use-sandbox in nix.conf
>    <http://nixos.org/nix/manual/#sec-conf-file> on non-NixOS)
>    - Built on platform(s)
>       - NixOS
>       - macOS
>       - other Linux distributions
>    - Tested via one or more NixOS test(s) if existing and applicable for
>    the change (look inside nixos/tests
>    <https://github.com/NixOS/nixpkgs/blob/master/nixos/tests>)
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
>   https://github.com/NixOS/nixpkgs/pull/32443
> Commit Summary
>
>    - erlangR20: 20.1 -> 20.1.7 (fixes CVE-2017-1000385)
>    - erlangR19: 19.3 -> 19.3.6.4 (fixes CVE-2017-1000385)
>    - erlangR18: 18.3.4.4 -> 18.3.4.7 (fixes CVE-2017-1000385)
>
> File Changes
>
>    - *M* pkgs/development/interpreters/erlang/R18.nix
>    <https://github.com/NixOS/nixpkgs/pull/32443/files#diff-0> (4)
>    - *M* pkgs/development/interpreters/erlang/R19.nix
>    <https://github.com/NixOS/nixpkgs/pull/32443/files#diff-1> (4)
>    - *M* pkgs/development/interpreters/erlang/R20.nix
>    <https://github.com/NixOS/nixpkgs/pull/32443/files#diff-2> (4)
>
> Patch Links:
>
>    - https://github.com/NixOS/nixpkgs/pull/32443.patch
>    - https://github.com/NixOS/nixpkgs/pull/32443.diff
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/32443>, or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AACBoV4-TfoXJNpBvwhdeVbeyfoOrVdOks5s-QWJgaJpZM4Q62Cd>
> .
>

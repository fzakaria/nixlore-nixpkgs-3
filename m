From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: allow using vscode extensions
Date: Wed, 25 Dec 2019 18:44:28 +0000
Message-ID: <76494.c568921792@nixpkgs.nixlore.dev>
In-Reply-To: <76494@nixpkgs.nixlore.dev>
References: <76494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76494#issuecomment-568921792
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't that break things if you were to have both vscode and vscodium
installed at the same time? (can't that atm)

On Wed, 25 Dec 2019, 14:06 Arnout Engelen, <notifications@github.com> wrote:

> The extensions are in /share/vscode/extensions even for vscodium, and that
> seems fine/convenient.
> Things done
>
>    - Tested using sandboxing (nix.useSandbox
>    <http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox> on
>    NixOS, or option sandbox in nix.conf
>    <http://nixos.org/nix/manual/#sec-conf-file> on non-NixOS linux)
>    - Built on platform(s)
>       - NixOS
>       - macOS
>       - other Linux distributions
>    - Tested via one or more NixOS test(s) if existing and applicable for
>    the change (look inside nixos/tests
>    <https://github.com/NixOS/nixpkgs/blob/master/nixos/tests>)
>    - Tested compilation of all pkgs that depend on this change using nix-shell
>    -p nixpkgs-review --run "nixpkgs-review wip"
>    - Tested execution of all binary files (usually in ./result/bin/)
>    - Determined the impact on package closure size (by running nix
>    path-info -S before and after)
>    - Ensured that relevant documentation is up to date
>    - Fits CONTRIBUTING.md
>    <https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md>.
>
> Notify maintainers
>
> cc @Synthetica9 <https://github.com/Synthetica9>
> ------------------------------
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/76494
> Commit Summary
>
>    - Allow using vscode extensions in vscodium
>
> File Changes
>
>    - *M* pkgs/applications/editors/vscode/with-extensions.nix
>    <https://github.com/NixOS/nixpkgs/pull/76494/files#diff-0> (2)
>
> Patch Links:
>
>    - https://github.com/NixOS/nixpkgs/pull/76494.patch
>    - https://github.com/NixOS/nixpkgs/pull/76494.diff
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/76494?email_source=notifications&email_token=ABV7PJ3RF4UAUZWVED4OWKLQ2NLG7A5CNFSM4J7E3IAKYY3PNVWWK3TUL52HS4DFUVEXG43VMWVGG33NNVSW45C7NFSM4ICTN7OA>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABV7PJYQ53I23XPOR26Y2PTQ2NLG7ANCNFSM4J7E3IAA>
> .
>

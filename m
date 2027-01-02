From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tack: fix nushell completer warning
Date: Sat, 02 Jan 2027 11:14:42 +0000
Message-ID: <610515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610515
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Currently nushell throws this warning:
```
Warning: nu::shell::deprecated

  ⚠ Positional completer input deprecated.
    ╭─[/nix/store/786p6p90f14ggainjpxkwpbiknxzxh36-tack-2.0.0/share/nushell/vendor/autoload/tack.nu:4:5]
  3 │         let previous = $env.config.completions.external.completer?
  4 │ ╭─▶     {|spans|
  5 │ │           if ($spans | first) == "tack" {
  6 │ │               COMPLETE=nu ^tack -- ...($spans | skip 1) | from json
  7 │ │           } else if $previous != null {
  8 │ │               do $previous $spans
  9 │ │           }
 10 │ ├─▶     }
    · ╰──── declares the legacy positional input `spans`
 11 │     }
    ╰────
  help: A command or external completer is handed one record, whose fields bind to the parameters it names: token, place,
        buffer. `spans` still receives its old positional value for compatibility, but this bridge will be removed in a
        future release. To migrate, use `[place]` and read `$place.command` for the token list of the command being
        completed, or `[buffer]` for the whole line.
```
Until this is fixed upstream by bumping the `caress` dependency >= 0.3.1 and cut a release, I propose this `postInstall` fix.

AI-Disclaimer: Anthropic Claude Sonnet 5.6 was used for researching the issue.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610515
base-commit: 73c84c482870cd7e0359b69e5851fc436a43ca3a

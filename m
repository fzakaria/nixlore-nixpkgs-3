From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nodePackages.livedown : init at 2.1.1
Date: Sat, 26 Aug 2017 10:05:25 +0000
Message-ID: <28584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28584
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
To add [livedown](https://github.com/shime/livedown) to node packages.

This PR have 2 commits to make diff more readable;

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

    $ nix-shell -I nixpkgs=/nix/nixpkgs -p nodePackages.livedown --run 'livedown -h'
    usage: livedown {COMMANDS} <PATH> {OPTIONS}

      Previews markdown from PATH in browser and watches for changes.

    COMMANDS:

      start PATH      Starts watching a file on a given absolute PATH.
      stop            Stops the livedown process.

    OPTIONS:

      -h, --help      You're reading it.
      --open          Opens the preview in the browser.
      --verbose       Provides debug messages.
      --port PORT     Specifies the port to use.
      --browser       Specifies the browser command line to execute.

    EXAMPLES:

      livedown start README.md --port 4242
      livedown start README.md --open --browser "firefox -P livedown"
      livedown start README.md --open --browser "'google chrome' --incognito"
      livedown stop

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28584
base-commit: 1e7358a875b31b91fd875461b2e4542d4dda3c42

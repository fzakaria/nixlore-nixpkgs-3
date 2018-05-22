From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] purple-xmpp-http-upload: init at 178096c
Date: Tue, 22 May 2018 03:40:16 +0000
Message-ID: <40908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40908
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds purple-xmpp-http-upload pidgin/libpurple plugin, which provides support for HTTP File Upload  (XMPP Protocol XEP-0363). This allows libpurple clients to send files via XMPP to clients which support XEP-0363.

**Note:** This will not allow you to send files to Conversations (Android XMPP client). Conversations uses Jingle (a different XEP) for file transfers.

**Important:** Be mindful that even when using OMEMO (lurch plugin) files are sent clear-text.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - ~[ ] macOS~
   - [X] other Linux distributions (Tested on Xubuntu)
- ~[ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- ~[ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~ New package, so there are no dependents.
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40908
base-commit: c68996f147aaec24309b2f59387b2aaa7a0f49c8

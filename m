From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.6 -> 2.3.7
Date: Mon, 15 Jul 2019 12:32:40 +0000
Message-ID: <64780.c511383033@nixpkgs.nixlore.dev>
In-Reply-To: <64780@nixpkgs.nixlore.dev>
References: <64780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64780#issuecomment-511383033
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Review per https://nixos.org/nixpkgs/manual/#sec-reviewing-contributions and top comment in https://raw.githubusercontent.com/NixOS/nixpkgs/master/.github/PULL_REQUEST_TEMPLATE.md .

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on `x86_64-linux`
- [ ] executables tested on `x86_64-linux`: *only `dovecot`*
- [x] all depending packages build: *`exim` (with `enableAuthDovecot` set)*

##### Comments

* The test in `nixos/tests/dovecot.nix` succeeds.
* Tested with a small custom configuration and Thunderbird: Mails are delivered flawlessly via POP3, stored and delivered flawlessly via IMAP.
* All tests described here were performed after rebasing the pull request onto current `nixos-unstable` channel.  To test from an unprivileged account, the `module_dir` patch was skipped.

**Edit**: Oops, sorry, I didn't see this got merged already.

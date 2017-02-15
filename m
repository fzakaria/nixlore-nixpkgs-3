From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] security-wrapper: Wrap <para> tags in a <note> tag
Date: Wed, 15 Feb 2017 03:36:02 +0000
Message-ID: <22815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22815
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a schema validation bug that breaks the build introduced in #16654 with [this commit](https://github.com/NixOS/nixpkgs/commit/69794e333a41f3d7d0de44da790c5d356c58e28b).

CC: @mrobbetts 

I tested this build on my EC2 machine and the docs build:

```
building path(s) ‘/nix/store/p6vxkpac1g2g1vvw04jivf05mprf220j-manual-olinkdb’
Writing /nix/store/p6vxkpac1g2g1vvw04jivf05mprf220j-manual-olinkdb/manual.db for book(book-nixos-manual)
./man-pages.xml validates
building path(s) ‘/nix/store/dyvfcm2vkkvp96i6qva0yks5ziz439jq-nixos-manpages’
building path(s) ‘/nix/store/cs6sjq4g1r71b18dikbls1ia366zndi8-nixos-manual’
./man-pages.xml validates
manual.xml validates
Writing options.html for appendix(ch-options)
Writing release-notes.html for appendix(ch-release-notes)
Writing index.html for book(book-nixos-manual)
building path(s) ‘/nix/store/2kip34gsi9g5b9mg3rwd84ybpx2s5pkf-nixos-help’
Note: Writing /nix/store/dyvfcm2vkkvp96i6qva0yks5ziz439jq-nixos-manpages/share/man/man5/configuration.nix.5
Note: Writing /nix/store/dyvfcm2vkkvp96i6qva0yks5ziz439jq-nixos-manpages/share/man/man8/nixos-build-vms.8
Note: Writing /nix/store/dyvfcm2vkkvp96i6qva0yks5ziz439jq-nixos-manpages/share/man/man8/nixos-generate-config.8
Note: Writing /nix/store/dyvfcm2vkkvp96i6qva0yks5ziz439jq-nixos-manpages/share/man/man8/nixos-install.8
Note: Writing /nix/store/dyvfcm2vkkvp96i6qva0yks5ziz439jq-nixos-manpages/share/man/man8/nixos-option.8
Note: Writing /nix/store/dyvfcm2vkkvp96i6qva0yks5ziz439jq-nixos-manpages/share/man/man8/nixos-rebuild.8
Note: Writing /nix/store/dyvfcm2vkkvp96i6qva0yks5ziz439jq-nixos-manpages/share/man/man8/nixos-version.8
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22815
base-commit: c34a52bf5da351a13211a87ebc1a7a32ef2af6ba

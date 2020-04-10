From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove configurable Java support in browsers, or comment that it does not work?
Date: Fri, 10 Apr 2020 14:28:15 +0000
Message-ID: <84909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84909
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* The **Chromium** NixOS wiki article https://nixos.wiki/wiki/Chromium#Java says:

  > To use Oracle's JRE as a browser's Java implementation, use the option "jre = true;"

  or

  > use the option "icedtea = true;"

  but these options do not even seem to exist for Chromium, and I cannot find them in the nixpkgs history.
* The **Firefox** NixOS wiki article https://nixos.wiki/wiki/Firefox#Firefox_ESR_and_Oracle_JDK says:
  > Firefox stops support of Java plugin. To use Java plugin you have to use special Firefox ESR, Extended Support Release.
  but that seems impossible with current nixpkgs, as we do not provide the ESR 52 release.
  https://github.com/NixOS/nixpkgs/pull/67214#issuecomment-523636125 says
  > One could technically try to build `firefox-esr-52` with icedtea support
  but this package no longer exists.

It seems that Java browser applet support is completely broken (upstream and for nixpkgs), and these wiki resources as well as the code in the Firefox [`wrapper.nix`](https://github.com/NixOS/nixpkgs/blob/87d321776199bdeb1febfffebac3d496644bd5db/pkgs/applications/networking/browsers/firefox/wrapper.nix#L42) are just misleading and inviting people to spend time on what cannot work anyway.

Does anybody know if it is actually possible to build any browser with Java support in nixpkgs >= 20.03?

If no, I think we should update the wiki and remove these pluging options, or at least comment that they do not work unless you override e.g. Firefox with a much older source code version that nixpkgs does not provide.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84909

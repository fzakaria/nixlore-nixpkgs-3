From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin is outdated, how to update it?
Date: Sun, 13 Aug 2017 10:41:03 +0000
Message-ID: <28225.c322034433@nixpkgs.nixlore.dev>
In-Reply-To: <28225@nixpkgs.nixlore.dev>
References: <28225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28225#issuecomment-322034433
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Solved** by using `update.nix`.

This is what I did;  `pwd` is git repo (`/nix/nixpkgs`)

    $ ls
    COPYING  default.nix  doc  drvs.txt  lib  maintainers  movepy.sh  nixos  pkgs  prtests.sh  README.md  result  tstpy.sh

    $ nix-build -A firefox-devedition-bin-unwrapped.updateScript

    $ ./result

    $ git diff
    diff --git a/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
    index a436cd46a1..97d11ede14 100644
    --- a/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
    +++ b/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
    @@ -1,955 +1,955 @@
    {
    -  version = "55.0b2";
    +  version = "56.0b2";
      sources = [
    -    { url = "http://archive.mozilla.org/pub/devedition/releases/55.0b2/linux-x86_64/ach/firefox-55.0b2.tar.bz2";
    +    { url = "http://archive.mozilla.org/pub/devedition/releases/56.0b2/linux-x86_64/ach/firefox-56.0b2.tar.bz2";
          locale = "ach";
          arch = "linux-x86_64";
    -      sha512 = "003297708bc29bdfd471ae4af99a39f3c4732a067ad56e7f5a49fe8caff7a88dbff9245a4e8843f504f80c0defd2c2fa62819e6b71c176da6cd0cfe9d1c614d2";
    +      sha512 = "87b42b752ce91ff7b144d81da8fb33d9d50c9501a24e00964e5a7e163754076bc4854f893cfffaae7e1612821e49a51887b7691109238ad553d7b9fe068b3fb6";
        }

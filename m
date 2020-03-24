From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 13:33:04 +0000
Message-ID: <83234.c603241026@nixpkgs.nixlore.dev>
In-Reply-To: <83234@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#issuecomment-603241026
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, I don't think it is possible to just add extra things to the end of the standard message, you have to replace it entirely, and copy/pasting the bulk of the message from trivial-builders.nix strikes me as a bit of a smell.

I see. Perhaps then it'd be nice to document that in the packages' notes, as in here: https://nixos.org/nixpkgs/manual/#sec-weechat and here: https://github.com/NixOS/nixpkgs/pull/77347/files#diff-f03a8f501d730eba83102a6be17115cb .. But don't feel I'm pressing you on this @kwohlfahrt - Nixpkgs has never been the best distro in terms of documentation :).

As for the rest of the improvements here @kwohlfahrt, I have some comments but overall, it seems you've done spectacular job :clap:. I have 1 question though before I'll give a full review:

~~Where does the file `$out/bin/quartus-prime-lite` which has this content:~~
```
#! /nix/store/8gy2bmpz3qawxr3g8hqhfgkf32wb0wfl-bash-4.4-p23/bin/bash
exec /nix/store/aj1k6hxh2pkcp785kaa088a5sf2j4i42-chrootenv/bin/chrootenv /nix/store/d8444db34caddd5vw93z4rm306bkrlvy-quartus-prime-lite-init "$(pwd)" "$@"
```
~~Comes from?~~  I think got it - it's what comes out of whatever's in `runScript`.

On a different topic, as for the modelsim executables, there are many:
```
drill           mc2_util        qhmake          sccom           vcom            verror          vmap            wlf2vcd
dumplog64       qhcvt           qhmap           scgenmod        vcover          vgencomp        vopt            wlfman
hm_entity       qhdel           qhsim           sdfcom          vdbg            vhencrypt       vovl            wlfrecover
jobspy          qhdir           qverilog        sm_entity       vdel            vlib            vrun            xml2ucdb
mc2com          qhgencomp       qvhcom          triage          vdir            vlog            vsim
mc2perfanalyze  qhlib           qvlcom          vcd2wlf         vencrypt        vmake           wlf2log
```
There are so many of them... Anyway, I've managed to find only this reference documenting them: https://www.intel.com/content/www/us/en/programmable/documentation/jeb1529967983176.html#mwh1410471006061 .

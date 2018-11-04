From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Implement rfc0035: default `name` from `pname`
Date: Sun, 04 Nov 2018 21:06:08 +0000
Message-ID: <49398.c435706083@nixpkgs.nixlore.dev>
In-Reply-To: <49398@nixpkgs.nixlore.dev>
References: <49398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49398#issuecomment-435706083
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented a different check, that doesn't seem to have any false positive:

```
      1 trace: pname Metaphone does not appear in name python2.7-metaphone-0.6
      1 trace: pname sat-0.6.1 does not appear in name salut-a-toi-0.6.1
      1 trace: version 0.0.0 does not appear in name python2.7-waitress-django
      1 trace: version 0.0.0 does not appear in name python3.7-waitress-django
      1 trace: version 0.0.17 does not appear in name typeshed
      1 trace: version 0.11.1 does not appear in name mist
      1 trace: version 0.1 does not appear in name python2.7-Snapper-GUI
      1 trace: version 0.1 does not appear in name python3.7-Snapper-GUI
      1 trace: version 0.25.2 does not appear in name brave
      1 trace: version 0.5.0 does not appear in name icr
      1 trace: version 0.5.5 does not appear in name python3.7-pathspec-0.5.9
      1 trace: version 0.6.1 does not appear in name kubectx
      1 trace: version 0.7.1.20180919 does not appear in name scry
      1 trace: version 0.7.2 does not appear in name python2.7-rbtools
      1 trace: version 0.7.3 does not appear in name vimiv
      1 trace: version 0.9.0 does not appear in name cadence
      1 trace: version 1.01 does not appear in name hid-listen
      1 trace: version 1.0b10 does not appear in name python2.7-html5lib-1.0.1
      1 trace: version 1.0 does not appear in name arm-trusted-firmware-sun50iw1p1-1.5
      1 trace: version 1.0 does not appear in name python3.7-urwidtrees
      1 trace: version 1.13.0 does not appear in name mupdf-1.10a
      1 trace: version 1.1 does not appear in name yojimbo
      1 trace: version 1.2.32 does not appear in name remmina-19.03pre-git
      1 trace: version 1.2.sakura.5 does not appear in name oneko-1.2.5
      1 trace: version 1.5 does not appear in name chicken-aes-export
      1 trace: version 1.7.9 does not appear in name python2.7-sphinx-1.2.3
      1 trace: version 2015-08-05 does not appear in name python2.7-repocheck
      1 trace: version 2015-08-05 does not appear in name python3.7-repocheck
      1 trace: version 2016-10-18 does not appear in name python3.7-pyinputevent
      1 trace: version 2017-06-04 does not appear in name beetle-pce-fast
      1 trace: version 2017-06-04 does not appear in name beetle-psx
      1 trace: version 2017-06-04 does not appear in name beetle-saturn
      1 trace: version 20180606 does not appear in name http-getter
      1 trace: version 2018 does not appear in name quickserve
      1 trace: version 2.2.0 does not appear in name python2.7-qutip
      1 trace: version 2.2.0 does not appear in name python3.7-qutip
      1 trace: version 2.27 does not appear in name elf-header
      1 trace: version 3.0.0 does not appear in name fileshelter
      1 trace: version 3639a2e90447e4640a03a44972560afe8f61aa48 does not appear in name libsignon-glib-2018-10-24
      1 trace: version 37 does not appear in name setup.patch
      1 trace: version 39022c86ddb5062a10fb0503ad9d81a8e532d527 does not appear in name gsignond-2018-10-04
      1 trace: version 4.1.5.2 does not appear in name omegat
      1 trace: version 4f7b118281667d22f1b3205edf0b775341fa49cb does not appear in name bookworm-2018-10-21
      1 trace: version 5.176.4 does not appear in name mx
      1 trace: version B.02.18 does not appear in name lshw-02.18b
      1 trace: version dnh3.3.2 does not appear in name enhanced-ctorrent
      2 trace: version 1.0.0 does not appear in name python2.7-svg2tikz
      2 trace: version 2016-10-18 does not appear in name python2.7-pyinputevent
      2 trace: version 2.3.2 does not appear in name libsignal-protocol-c
```

I think I can have all those fixed in a few hours, I'll open a new PR then.

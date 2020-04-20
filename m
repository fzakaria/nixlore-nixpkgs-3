From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs: providing ImageMagick support
Date: Mon, 20 Apr 2020 18:11:44 +0000
Message-ID: <70631.c616723899@nixpkgs.nixlore.dev>
In-Reply-To: <70631@nixpkgs.nixlore.dev>
References: <70631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70631#issuecomment-616723899
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cab404

Kind of...

Telega starts to intialize. But fails with error code:
```
error in process filter: telega--authorization-ready: TDLib version=1.5.0 < 1.6.0 (min required), please upgrade TDLib and recompile ‘telega-server’
error in process filter: TDLib version=1.5.0 < 1.6.0 (min required), please upgrade TDLib and recompile ‘telega-server’
```
I'm sitting on the current `nixos-unstable` and current TDLib is 1.6.0.

So it seems state in the link you provided needs additionally an old TDLib.

I would try up-to-date `emacsPackages.telega`, as you did now. I was puzzled before, and now I  now know that Emacs uses both own package repo as also Emacs packages installed through NixOS. I've seen today that NixOS Emacs in `package-directory-list` from the get-go already provides a proper NixOS path to find provided Emacs NixPkgs.

...

Yep, it works.

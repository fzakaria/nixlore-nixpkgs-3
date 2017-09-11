From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Mon, 11 Sep 2017 05:45:01 +0000
Message-ID: <27923.c328421874@nixpkgs.nixlore.dev>
In-Reply-To: <27923@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#issuecomment-328421874
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might reconsider what to do about i686 nixos tests of big stuff.  I now removed `plasma5.i686-linux` from `tested` jobset on master, and we might want to avoid other tests on i686 that have heavy build-time closures, e.g. `xmonad`.  (EDIT: I would probably keep releasing the i686 minimal ISO.)

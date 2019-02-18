From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: fix config breakage introduced for configs using 'false'
Date: Mon, 18 Feb 2019 09:20:26 +0000
Message-ID: <55628.c464651518@nixpkgs.nixlore.dev>
In-Reply-To: <55628@nixpkgs.nixlore.dev>
References: <55628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55628#issuecomment-464651518
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird thing: this PR makes `arpack` tests [segfault](https://hydra.nixos.org/build/89035519).  I reproduced a few times on x86_64-linux: it working when I revert this PR (32322da1a6e) and breaking otherwise.  /cc maintainer @ttuegel.

EDIT: `arpack` seems interesting due to `octave` depending on it.

From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projectm: adopt, Qt{4->5}, {2->3}1.0, patch rpath, clean-up closure
Date: Mon, 07 Oct 2019 20:42:48 +0000
Message-ID: <70433.c539195586@nixpkgs.nixlore.dev>
In-Reply-To: <70433@nixpkgs.nixlore.dev>
References: <70433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70433#issuecomment-539195586
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating this fine piece of software! Unfortunately it doesn't seem to work for me:
```
$ cd nixpkgs
$ git checkout adopt-projectm
$ nix-build . -A projectm
...
$ ./result-bin/bin/projectM-pulseaudio
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

zsh: abort      ./result-bin/bin/projectM-pulseaudio
```
Issue #68615 seems similar.

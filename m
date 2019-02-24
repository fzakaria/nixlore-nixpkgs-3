From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim-plugins: Added more vim plugins
Date: Sun, 24 Feb 2019 16:21:12 +0000
Message-ID: <56250.c466791103@nixpkgs.nixlore.dev>
In-Reply-To: <56250@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250#issuecomment-466791103
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I'm just trying to build the package, but it seems that you didn't build it with the sandbox (which doesn't get network access):

```
patching script interpreter paths in .
./install.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/53wi068kjrqfr2j0hzcxhbw2xaa990jr-bash-4.4-p23/bin/bash -e"
curl: (6) Could not resolve host: update.tabnine.com
builder for '/nix/store/0snyvsm80jv2g3k60masnp44m519a69j-vimplugin-deoplete-tabnine-2019-01-14.drv' failed with exit code 6
error: build of '/nix/store/0snyvsm80jv2g3k60masnp44m519a69j-vimplugin-deoplete-tabnine-2019-01-14.drv' failed
```

Please take a look at all the checkmarks in the pull request template, they're there for a reason. Unfortunately we can't merge impure builds into nixpkgs, you'll have to work around this (either by supplying a fixed output derivation for the download or not doing the download at all).

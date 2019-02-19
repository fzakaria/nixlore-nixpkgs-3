From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygmentex: add tlType attribute; install latex style and demo
Date: Tue, 19 Feb 2019 23:07:45 +0000
Message-ID: <56063.c465349179@nixpkgs.nixlore.dev>
In-Reply-To: <56063@nixpkgs.nixlore.dev>
References: <56063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56063#issuecomment-465349179
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to work for me. I'm trying to do
```bash
nix-shell -I nixpkgs=`pwd`/nixpkgs --pure \
  -p 'texlive.combine { pygmentex = { pkgs = [pygmentex]; }; inherit (texlive) scheme-basic; }' \
  -p which \
  --run "which pygmentex; which pygmentex.py"
```
Perhaps you need to set `tlType = "bin"` for this or put pygmentex.py into "$out/scripts/pygmentex/" like it is in `builtins.elemAt texlive.pygmentex.pkgs 0`.

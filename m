From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Allow olinks from options to the manual
Date: Mon, 02 May 2016 05:20:30 +0000
Message-ID: <14700.c216106880@nixpkgs.nixlore.dev>
In-Reply-To: <14700@nixpkgs.nixlore.dev>
References: <14700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14700#issuecomment-216106880
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that #15108 goes away with this PR.

```
$ time sudo nix-build nixos/release.nix -A manual.x86_64-linux
these derivations will be built:
  /nix/store/m2k73xqy4pd3vgg3v7f66526sb1w4qwa-options-db.xml.drv
  /nix/store/d9bmgn2k3nc56afqy7j8zld6bfx13jsm-manual-olinkdb.drv
  /nix/store/hxfkcrpv9ya1g9x9c20v7y2v59gq3n45-nixos-manual.drv
building path(s) ‘/nix/store/r07ma6z0hrmjzpy9yy034mhfz1yp8j7v-options-db.xml’
building path(s) ‘/nix/store/ys1ka8w064vn9dg27d75cvzy3nfp5xwz-manual-olinkdb’
Writing /nix/store/ys1ka8w064vn9dg27d75cvzy3nfp5xwz-manual-olinkdb/manual.db for book(book-nixos-manual)
./man-pages.xml validates
building path(s) ‘/nix/store/n2n34mx5m8wzs2dsngv6nwhq3k9y3nb6-nixos-manual’
manual.xml validates
Writing options.html for appendix(ch-options)
Writing release-notes.html for appendix(ch-release-notes)
Writing index.html for book(book-nixos-manual)
/nix/store/n2n34mx5m8wzs2dsngv6nwhq3k9y3nb6-nixos-manual

real    0m58.829s
user    0m40.082s
sys 0m11.637s
```

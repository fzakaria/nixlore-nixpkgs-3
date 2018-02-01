From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shady urls in texlive
Date: Thu, 01 Feb 2018 16:44:46 +0000
Message-ID: <34490.c362326328@nixpkgs.nixlore.dev>
In-Reply-To: <34490@nixpkgs.nixlore.dev>
References: <34490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34490#issuecomment-362326328
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@22459 As far as I understand we use same tarballs that are intended to be used by tlmgr and those are rolling-release only. There are also source files that doesn't seem to be updated [1] or you could probably fetch them from SVN [2]. This will probably require some major change to how our texlive is built.

As far as URL's go, they, indeed, don't point to any of the official sources. On the other hand, nix checks all the hashes for downloads so one can possibly audit those downloads for specific version of nixpkgs. I'm not sure if anybody does that, so de-facto, it seems, we are just trusting our maintainer (who, in this instance, is me) that they mirrored texlive packages as they were at the time. If you don't want to rely on trusting a maintainer you could: locally bump texlive version to use upstream rolling-release (there is a script [3] to bump the hashes), or you could work on changing texlive infrastructure in nixpkgs to use the official mirrors.

[1] http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2017/
[2] https://tug.org/texlive/svn/
[3] https://github.com/NixOS/nixpkgs/blob/eefa8d4191c113e8c325ff799bd2ac04e93a7e09/pkgs/tools/typesetting/tex/texlive/default.nix#L39-L40

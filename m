From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate lesstif: port motif to darwin and switch texlive to motif
Date: Sun, 07 Aug 2016 21:39:02 +0000
Message-ID: <17359.c238110223@nixpkgs.nixlore.dev>
In-Reply-To: <17359@nixpkgs.nixlore.dev>
References: <17359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17359#issuecomment-238110223
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old texlive package can't be recompiled (mirror gone; missing tarballs. https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-207384934). So, I'm trying to piggy back on the upgrade PR for texlive-new (https://github.com/NixOS/nixpkgs/issues/16391).

(EDIT) To expand on that, the texlive people overwrote the tarballs on their website so the package broke. That is, if one were to try `nix-build -E 'with import ./. {}; texlive.combine { inherit (texlive) scheme-full scheme-gust xdvi; }' -Q` or whatever, the download will fail over the checksum. This means that the old package can't be updated.
On a more positive note, that just leaves texlive-new :D

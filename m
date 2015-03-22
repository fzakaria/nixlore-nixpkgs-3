From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive's updmap fails with "can't locate TeXLive/TMUtils.pm" in @INC
Date: Sun, 22 Mar 2015 11:00:47 +0000
Message-ID: <6764.c84587871@nixpkgs.nixlore.dev>
In-Reply-To: <6764@nixpkgs.nixlore.dev>
References: <6764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6764#issuecomment-84587871
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out why I can't edit updmap in the aggregation directory. It is a symlink:
`TexLive-linkdir/updmap -> /nix/store/1kg8p9jbznpwx7vmv1gr710pp3m4gx9g-texlive-core-2014/share/texmf-dist/scripts/texlive/updmap.pl`. What do you think about copying with the symlink dereference flag `-L` and then fixup the updmap file in the aggregation directory.

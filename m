From: "mtreca" <mtreca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts: provide opentype files for X11 bitmap fonts
Date: Tue, 18 Feb 2020 13:17:45 +0000
Message-ID: <75160.c587455457@nixpkgs.nixlore.dev>
In-Reply-To: <75160@nixpkgs.nixlore.dev>
References: <75160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75160#issuecomment-587455457
X-GitHub-Login: mtreca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a fair share of reading on this issue today.

According to the [Fedora bugtracker](https://bugzilla.redhat.com/show_bug.cgi?id=1753295), converting bitmap fonts automatically using `fonttofsnt` can introduce errors and spacing issues (I did witness some when converting fonts like `misc fixed` when I was on Arch). They however came up with a [python script](https://ndim.fedorapeople.org/stuff/bitmapfonts2otb/bitmapfonts2otb.py) that seems to yield better results (even though it still calls `fonttofsnt` under the hood).

This issue also mentions that pango is never likely to be "fixed" since there is a common willingness to drop support for type 1 bitmap fonts in order to support a newer standard. I guess that means that type 1 bitmap support will eventually have to be dropped.

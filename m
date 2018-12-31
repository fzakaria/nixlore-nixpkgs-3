From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Tracker: no miners
Date: Mon, 31 Dec 2018 09:59:43 +0000
Message-ID: <53110.c450627295@nixpkgs.nixlore.dev>
In-Reply-To: <53110@nixpkgs.nixlore.dev>
References: <53110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53110#issuecomment-450627295
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took look (though on unstable with gnome 3.30).

`tracker daemon --list-miners-available` lists zero miners here as well, but the services are running and eg. gnome-photos and gnome-music is working. So I suspect this isn't actually a problem.

It's worth double checking that you've turned on tracking for the relevant directories, either through `Settings` -> `Search` -> gear at the bottom right. Or doing something like this `dconf write /org/freedesktop/tracker/miner/files/index-recursive-directories ['&PICTURES', '&DOCUMENTS', '&MUSIC']`.

Now, `gnome-documents` isn't working here either. But it looks like this is the problem
> des. 31 10:15:28 x1 .gnome-document[18107]: Failed to load shared library '/nix/store/ph28v47rmjs6mvnddxmskj1cgakjf67l-gnome-documents-3.30.0/lib/gnome-documents/libgdprivate-1.0.so' referenced by the typelib: libgd.so: cannot open shared object file: No such file or directory

This seems to result from broken linking:
```
cd $(nix eval nixpkgs.gnome3.gnome-documents --raw)/lib/gnome-documents
❯ ldd libgdprivate-1.0.so | rg libgd
	libgd.so => not found
        ...
```

@jtojnar have filed an upstream issue for this: https://gitlab.gnome.org/GNOME/gnome-documents/issues/5 We should probably apply his mentioned fix.

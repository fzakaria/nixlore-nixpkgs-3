From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pythonFull vs. python distinction causes (me) a lot of pain
Date: Thu, 06 Oct 2016 15:18:25 +0000
Message-ID: <19255.c251994778@nixpkgs.nixlore.dev>
In-Reply-To: <19255@nixpkgs.nixlore.dev>
References: <19255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19255#issuecomment-251994778
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vcunat 

So putting `tkinter` in a separate output gives

```
$ du -sch $(nix-store -qR $(nix-build -A python35))
23M     /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24
952K    /nix/store/4kmvzlc587bmx6lbfqy171pim5za36az-sqlite-3.14.1
172K    /nix/store/scblgh0h3sh65s0rp0nv79rr82mjd6cm-attr-2.4.47
200K    /nix/store/6h29qi09p6p4kh04n3pyg7wa0sn7gryv-acl-2.2.52
7.5M    /nix/store/m4fscyf6j97wh5yfi6gww86x79jsw321-ncurses-6.0
396K    /nix/store/9a3x1y7pbsj98yn7rgan0341wkpfjngw-readline-6.3p08
84K     /nix/store/9jplq6zqlfixn2drgq07jgvcabjrmn47-bzip2-1.0.6.0.1
104K    /nix/store/b5mwbrx8cldkchiqgwgkaagw91xfjr89-zlib-1.2.8
3.4M    /nix/store/cax4kw158vdgx5wz9j0chhh7aszsjq2h-openssl-1.0.2j
832K    /nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46
676K    /nix/store/vxp1gknlmmhb6ham6zgi1b2dm3cy9ydx-gdbm-1.12
400K    /nix/store/zgdgh3bhiqnxdfpsh9wsq2ci7f47xmp4-xz-5.2.2
11M     /nix/store/zhhb02yrp03xzfrpk06ixb0gmwrjmjff-coreutils-8.25
71M     /nix/store/hd20aks7791aa655ksnsk2wp19zpilk8-python3-3.5.2
118M    total
```

instead of

```
$ du -sch $(nix-store -qR $(nix-build -A python35))
23M     /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24
84K     /nix/store/9jplq6zqlfixn2drgq07jgvcabjrmn47-bzip2-1.0.6.0.1
104K    /nix/store/b5mwbrx8cldkchiqgwgkaagw91xfjr89-zlib-1.2.8
248K    /nix/store/rapy57vhj8fckrh7wbpm5fzlls62k6yq-libpng-apng-1.6.23
892K    /nix/store/07fdvyiml8hayl2xs1f7vldn8nlh2gkb-freetype-2.6.5
32K     /nix/store/1v5pbv6wigbs6mqwafnz836rbc278yi6-libXau-1.0.8
756K    /nix/store/3yxc0r7ms1br2z9kb9vxcb1r50h0fdrx-dejavu-fonts-2.37-minimal
952K    /nix/store/4kmvzlc587bmx6lbfqy171pim5za36az-sqlite-3.14.1
40K     /nix/store/ha1awfhfl8107qgj77g4clc040668f93-libXdmcp-1.1.2
1.4M    /nix/store/g34vm9agkdr96cm4i1iisg6n5f9i7f6h-libxcb-1.12
3.5M    /nix/store/jhc9wckygk0a0mcfzia7xc9lgd5y69mn-libX11-1.6.3
60K     /nix/store/5ad8vggvqmx0d1rhchwa276jdi5m3sxs-libXrender-0.9.9
172K    /nix/store/scblgh0h3sh65s0rp0nv79rr82mjd6cm-attr-2.4.47
200K    /nix/store/6h29qi09p6p4kh04n3pyg7wa0sn7gryv-acl-2.2.52
7.5M    /nix/store/m4fscyf6j97wh5yfi6gww86x79jsw321-ncurses-6.0
396K    /nix/store/9a3x1y7pbsj98yn7rgan0341wkpfjngw-readline-6.3p08
3.4M    /nix/store/cax4kw158vdgx5wz9j0chhh7aszsjq2h-openssl-1.0.2j
196K    /nix/store/nq9bc7x8r8xh40yprwdrkbxhmigazwz0-expat-2.2.0
300K    /nix/store/i8i2j0i2y8d158kma8lzh8wk8m9idp96-fontconfig-2.11.1-lib
120K    /nix/store/gymfw5r2kmq05n9ydyg46qsqmh9n7ri8-libXft-2.3.2
832K    /nix/store/nyj6xd7s1n1w8c0xdwk5ddhi7bjcyi9x-bash-4.3-p46
7.3M    /nix/store/x1rpiq9h8wpnga0s8vsmdhzvai5a3x30-tcl-8.6.6
3.4M    /nix/store/irlshka7bbsp5gnmvjsrx7gh9a277mvj-tk-8.6.6
676K    /nix/store/vxp1gknlmmhb6ham6zgi1b2dm3cy9ydx-gdbm-1.12
400K    /nix/store/zgdgh3bhiqnxdfpsh9wsq2ci7f47xmp4-xz-5.2.2
11M     /nix/store/zhhb02yrp03xzfrpk06ixb0gmwrjmjff-coreutils-8.25
73M     /nix/store/8wshs9znf0kkwbyj4fvdy69ssadm3vmq-python3-3.5.2
138M    total
```

That's a saving of 20 MB, but still 30 MB more than Python 2.7.

If we're happy with this solution I'll make the changes to the other interpreter versions and docs as well.

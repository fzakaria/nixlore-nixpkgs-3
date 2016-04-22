From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Fri, 22 Apr 2016 15:41:05 +0000
Message-ID: <14874.c213479517@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-213479517
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thought I'd add my 2 cents on cache download issue.

I've seen two types of network errors. One that leads to a hang when initiating many downloads with `download-from-binary-cache.pl`: I will paste the error message next time I get it.

The other leads to this error:

```
*** Downloading ‘http://cache.nixos.org/nar/0jlld4di2l1yygx6qnchv5kpvgar91lzqaiih57wh6n0vfwx7lc0.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/sl866aqxc10aa63pb1clvgxsrv8dywnw-hook’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   250    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100   229  100   229    0     0   1523      0 --:--:-- --:--:-- --:--:--  1523
/nix/store/skdijd3r067cbhh5dn6ya83cz33and2w-xz-5.2.2-bin/bin/xz: (stdin): File format not recognized
error: unexpected end-of-file
download of ‘http://cache.nixos.org/nar/0jlld4di2l1yygx6qnchv5kpvgar91lzqaiih57wh6n0vfwx7lc0.nar.xz’ failed: No such file or directory
```

Both are fixed by waiting and retrying.

They occur often enough that I get them about 3 times _each_ on a `nixos-rebuild` that downloads the full OS.

Also see #9081

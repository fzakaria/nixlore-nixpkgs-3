From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url fails to fetch local file (1.5G)
Date: Mon, 16 Mar 2015 15:55:30 +0000
Message-ID: <6828.c81757763@nixpkgs.nixlore.dev>
In-Reply-To: <6828@nixpkgs.nixlore.dev>
References: <6828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6828#issuecomment-81757763
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured it out, it's because `nix-prefetch-url` uses /tmp to write the file.

```
tmpfs           768M   20K  768M   1% /run/user/499
```

Running it as root results into:

```
$ nix-prefetch-url file:///home/ielectric/Downloads/PA_Linux_79317.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1463M  100 1463M    0     0   514M      0  0:00:02  0:00:02 --:--:--  479M
terminate called after throwing an instance of 'std::bad_alloc'
  what():  std::bad_alloc
Aborted

$  nix-env --version
nix-env (Nix) 1.9pre4045_bd91064
```

cc @edolstra

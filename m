From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrar: update 3.9.10 to 5.1.2
Date: Thu, 17 Apr 2014 12:32:56 +0000
Message-ID: <2247.c40708789@nixpkgs.nixlore.dev>
In-Reply-To: <2247@nixpkgs.nixlore.dev>
References: <2247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2247#issuecomment-40708789
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unrar devs have a funny way of managing their versions numbers:

```
$ nix-build -A unrar
/nix/store/b41c6inrwwnfgx5qbxi6x9g99s6la015-unrar-3.9.10
$ ./result/bin/unrar 
UNRAR 3.93 freeware      Copyright (c) 1993-2010 Alexander Roshal
[...]
```

So unrar 3.9.10 source archive builds unrar 3.93. Hm... Has it gotten any better in the new version?

```
$ git checkout origin/pr/2247
[...]
HEAD is now at 8e4057d... unrar: update 3.9.10 to 5.1.2
$ nix-build -A unrar
[...]
/nix/store/wqmfj7xdwgck29kbxv6ld7d7kzk0l8rc-unrar-5.1.2
$ ./result/bin/unrar 
UNRAR 5.10 beta 2 freeware      Copyright (c) 1993-2014 Alexander Roshal
```

No! The unrar 5.1.2 source archive builds unrar 5.10 beta 2! Oh well....

Anyway, I pushed to master (0af5954f5bf4ead2d7300ca67d5ac60270dddf74). Thanks!

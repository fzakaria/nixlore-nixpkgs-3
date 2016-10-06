From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idrisPackages.optparse: init at 2016-06-18 [wip]
Date: Thu, 06 Oct 2016 11:16:48 +0000
Message-ID: <19018.c251934112@nixpkgs.nixlore.dev>
In-Reply-To: <19018@nixpkgs.nixlore.dev>
References: <19018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19018#issuecomment-251934112
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! Happens for idris-packaged libs too, _unless_ you happen to request a library in the top-level namespace. strace output showing the issue (for `:load Data.So`):

``` strace
5098  stat("/nix/store/w5k4wr6lznjy37n6qmimcw994ip5y8ml-idris-0.12.3/lib/idris-0.12.3/base/Data.ibc", 0x2046528b0) = -1 ENOENT (No such file or directory)
5098  stat("/nix/store/w5k4wr6lznjy37n6qmimcw994ip5y8ml-idris-0.12.3/lib/idris-0.12.3/base/Data.ibc", 0x204652b40) = -1 ENOENT (No such file or directory)
5098  stat("/nix/store/w5k4wr6lznjy37n6qmimcw994ip5y8ml-idris-0.12.3/lib/idris-0.12.3/base/Data.So.idr", 0x204652de0) = -1 ENOENT (No such file or directory)
5098  stat("/nix/store/w5k4wr6lznjy37n6qmimcw994ip5y8ml-idris-0.12.3/lib/idris-0.12.3/base/Data.So.lidr", 0x20142e090) = -1 ENOENT (No such file or directory)
```

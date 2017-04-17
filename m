From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gazebo doesn't find boost
Date: Mon, 17 Apr 2017 12:13:24 +0000
Message-ID: <24965.c294473557@nixpkgs.nixlore.dev>
In-Reply-To: <24965@nixpkgs.nixlore.dev>
References: <24965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24965#issuecomment-294473557
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ldd /nix/store/flmlfcg9ambpi54aq4m7lzmh6wbzg1x0-gazebo-6.5.1/bin/gzclient | grep boost | grep system
        libboost_system.so.1.60.0 => /nix/store/9bh83d2mxy631333016c3rp7zrlqq6gv-boost-1.60.0/lib/libboost_system.so.1.60.0 (0x00007fa5ec47e000)
        libboost_filesystem.so.1.60.0 => /nix/store/9bh83d2mxy631333016c3rp7zrlqq6gv-boost-1.60.0/lib/libboost_filesystem.so.1.60.0 (0x00007fa5ec264000)
        libboost_system.so.1.62.0 => not found
        libboost_system.so.1.62.0 => /nix/store/07br8gbzckc1bdlnvzh74nfzwxbia3hx-boost-1.62.0/lib/libboost_system.so.1.62.0 (0x00007fa5e52d6000)
        libboost_filesystem.so.1.62.0 => /nix/store/07br8gbzckc1bdlnvzh74nfzwxbia3hx-boost-1.62.0/lib/libboost_filesystem.so.1.62.0 (0x00007fa5e50bc000)
```

It's unclear why there's the boost_system stuff three times, two that presumably nix patched correctly, one that it missed...

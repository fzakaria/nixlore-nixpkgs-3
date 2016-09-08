From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Thu, 08 Sep 2016 13:30:18 +0000
Message-ID: <18209.c245597480@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-245597480
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `x42-plugins` error is really strange: looks like the tar.xz file can't be unpacked, but the same file with the same hash works fine in other builds…

http://hydra.nixos.org/build/39823818/nixlog/1/raw

```
unpacking source archive /nix/store/jg8rqgbprijqg2fmcgd2zj80azg783hm-x42-plugins-20160619.tar.xz
do not know how to unpack source archive /nix/store/jg8rqgbprijqg2fmcgd2zj80azg783hm-x42-plugins-20160619.tar.xz
builder for ‘/nix/store/qbxcpqh6dj551qhg9v5ra2p68dhl4rrh-x42-plugins-20160619.drv’ failed with exit code 1
```

The very same xz file is unpacked just fine here:
http://hydra.nixos.org/build/40037087/log/raw

```
unpacking source archive /nix/store/jg8rqgbprijqg2fmcgd2zj80azg783hm-x42-plugins-20160619.tar.xz
source root is x42-plugins-20160619
```

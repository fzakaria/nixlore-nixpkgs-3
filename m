From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: 2.6.149990.1216 -> 2.7.162522.0121
Date: Fri, 01 Feb 2019 12:09:01 +0000
Message-ID: <54969.c459702655@nixpkgs.nixlore.dev>
In-Reply-To: <54969@nixpkgs.nixlore.dev>
References: <54969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54969#issuecomment-459702655
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using strace (`strace ./result/bin/zoom-us 2>&1 | grep open | grep -v /nix/store | grep -v ENOENT`), found that it makes access to 
```
openat(AT_FDCWD, "/home/danbst/.nix-profile/lib/qt-5.9/plugins/platforms", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
openat(AT_FDCWD, "/run/current-system/sw/lib/qt-5.9/plugins/platforms", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
```
which itself is linked from `/nix/store/9ffpk26yaaxjj9n9717ncsrb2vyppycm-zoom-us-qt-5.9.3/lib/qt-5.9/plugins/platforms`.

So, it is indeed trying to use incompatible versions of Qt, left from already installed Zoom.

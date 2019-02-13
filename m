From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv7l images are unable to run nixos-rebuild, nix, etc.
Date: Wed, 13 Feb 2019 05:13:50 +0000
Message-ID: <51798.c463061402@nixpkgs.nixlore.dev>
In-Reply-To: <51798@nixpkgs.nixlore.dev>
References: <51798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51798#issuecomment-463061402
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I wonder if someone can help me. My machine finally finished its update! And now I am trying to make my own sd-image.

My problem is with `lkl`, which refuses to build on armv7. After adding `armv7l-linux` to its list of platforms, I get the build error:
```
lib/hijack/hijack.c: In function 'fcntl':
lib/hijack/hijack.c:242:18: error: '__lkl__NR_fcntl' undeclared (first use in this function); did you mean '__lkl__NR_fcntl64'?
  return lkl_call(__lkl__NR_fcntl, 3, fd, lkl_fcntl_cmd_xlate(cmd), arg);
                  ^~~~~~~~~~~~~~~
                  __lkl__NR_fcntl64
```
Which seems maybe related to https://github.com/lkl/linux/pull/372? Their fix seems to specifically look for android though, which won't help of course.

Any ideas?

Thinking differently, the package needs `lkl` only to make use of the `cptofs` command inside the builder. Is there an alternative way to get this effect? I guess we cannot just mount the fs and `cp` things to it in the build environment?

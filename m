From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake docs not installed
Date: Fri, 06 May 2016 18:43:08 +0000
Message-ID: <15184.c217525907@nixpkgs.nixlore.dev>
In-Reply-To: <15184@nixpkgs.nixlore.dev>
References: <15184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15184#issuecomment-217525907
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like multiple-outputs trouble: 

```
$ nix-shell --pure -p cmake.all strace --run "strace -f cmake --help-variable-list
open("/nix/store/0fpn055wzzjksikp7msys9qh9ggdf48q-cmake-3.4.3/share/cmake-3.4/Help/variable/", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)

```

Should be /nix/store/6q5q5bjvsw2zzm67g9qh4nsf1m11vrj6-cmake-3.4.3-doc/ instead

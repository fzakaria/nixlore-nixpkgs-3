From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom black video on NixOS
Date: Tue, 03 Jul 2018 01:03:07 +0000
Message-ID: <41203.c401981611@nixpkgs.nixlore.dev>
In-Reply-To: <41203@nixpkgs.nixlore.dev>
References: <41203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41203#issuecomment-401981611
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the following:

```
strace -f -e trace=file ./result/bin/zoom-us 2>&1 >/dev/null | grep "\.so"
```

results in the output:

```
[pid 20261] openat(AT_FDCWD, "./libturbojpeg.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 20261] openat(AT_FDCWD, "./libturbojpeg.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 20261] openat(AT_FDCWD, "./libturbojpeg.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 20261] openat(AT_FDCWD, "./libturbojpeg.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 20261] openat(AT_FDCWD, "./libturbojpeg.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 20261] openat(AT_FDCWD, "./libturbojpeg.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

This happens many times a second, probably corresponding to the frame rate of my webcam. What's sort of terrible is that it is attempting to load from AT_FDCWD, and I don't know how to patch the binary to use `dlopen` in a more sane way.

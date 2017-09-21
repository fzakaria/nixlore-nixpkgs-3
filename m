From: "lambdafu" <lambdafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: can't find frei0r-plugins (and other missing dependencies)
Date: Thu, 21 Sep 2017 14:58:00 +0000
Message-ID: <29614.c331183118@nixpkgs.nixlore.dev>
In-Reply-To: <29614@nixpkgs.nixlore.dev>
References: <29614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29614#issuecomment-331183118
X-GitHub-Login: lambdafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With strace I could find the list of searched directories:

```
$ strace kdenlive 2>&1 | grep frei0r
open("/nix/store/vp0ndwc33bj1742pdly2d58kpxr2gvzy-mlt-6.4.1/lib/mlt/libmltfrei0r.so", O_RDONLY|O_CLOEXEC) = 11
open("/nix/store/vp0ndwc33bj1742pdly2d58kpxr2gvzy-mlt-6.4.1/share/mlt/frei0r/blacklist.txt", O_RDONLY) = 11
open("/nix/store/vp0ndwc33bj1742pdly2d58kpxr2gvzy-mlt-6.4.1/share/mlt/frei0r/param_name_map.yaml", O_RDONLY) = 11
read(11, "# MLT frei0r param name mapping "..., 4096) = 248
open("/home/marcus/.frei0r-1/lib", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/local/lib/frei0r-1", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/opt/local/lib/frei0r-1", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib64/frei0r-1", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/frei0r-1", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

Which allowed me this work around:

```
$ ls -l /home/marcus/.frei0r-1
lrwxrwxrwx 1 marcus users 77 Sep 21 16:48 /home/marcus/.frei0r-1 -> /nix/store/m6jn92f5vx9vjai0xc13gl2dinl69bbm-frei0r-plugins-1.6.1/lib/frei0r-1
```

Not great, but at least I can use kdenlive a bit...

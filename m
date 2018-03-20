From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: can't find frei0r-plugins (and other missing dependencies)
Date: Tue, 20 Mar 2018 10:23:34 +0000
Message-ID: <29614.c374546351@nixpkgs.nixlore.dev>
In-Reply-To: <29614@nixpkgs.nixlore.dev>
References: <29614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29614#issuecomment-374546351
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak  Thanks for strace!  
```
open("/home/davidak/.frei0r-1/lib", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/local/lib/frei0r-1", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/opt/local/lib/frei0r-1", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib64/frei0r-1", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/usr/lib/frei0r-1", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

this is result of "# updatedb && locate frei0r | less -X"
```
/nix/store/rdq9kykkpf0c0pimjf2rqcqvm7jzvv3j-system-path/lib/frei0r-1
/nix/store/rdq9kykkpf0c0pimjf2rqcqvm7jzvv3j-system-path/lib/gstreamer-1.0/libgstfrei0r.la
/nix/store/rdq9kykkpf0c0pimjf2rqcqvm7jzvv3j-system-path/lib/gstreamer-1.0/libgstfrei0r.so
/nix/store/rdq9kykkpf0c0pimjf2rqcqvm7jzvv3j-system-path/lib/pkgconfig/frei0r.pc
/nix/store/rdq9kykkpf0c0pimjf2rqcqvm7jzvv3j-system-path/share/doc/frei0r-plugins
/nix/store/z15112vx42jxgzl4c8k0kasdpri01a3d-system-path/lib/frei0r-1
/nix/store/z15112vx42jxgzl4c8k0kasdpri01a3d-system-path/lib/gstreamer-1.0/libgstfrei0r.la
/nix/store/z15112vx42jxgzl4c8k0kasdpri01a3d-system-path/lib/gstreamer-1.0/libgstfrei0r.so
/nix/store/z15112vx42jxgzl4c8k0kasdpri01a3d-system-path/lib/pkgconfig/frei0r.pc
/nix/store/z15112vx42jxgzl4c8k0kasdpri01a3d-system-path/share/doc/frei0r-plugins
```

apparently kdenlive searches for "frei0r" inside "/usr/lib", however the library is installed into "/lib".
needs file patching.

Possible workaround could be (untested!):
(pkgs.runCommand "ln-frei0r" { } ''
ln -s {/run/current-system/sw/lib/frei0r-1,$out/lib/frei0r-1} $out/usr/lib/frei0r-1
'')
right inside environment.systemPackages

in the spirit of: https://github.com/NixOS/nixpkgs/issues/27050#issuecomment-373171024
I am still learning my way with nix, sorry.

From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] sage: Add darwin support
Date: Mon, 20 Aug 2018 08:28:55 +0000
Message-ID: <45364.c414238467@nixpkgs.nixlore.dev>
In-Reply-To: <45364@nixpkgs.nixlore.dev>
References: <45364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45364#issuecomment-414238467
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The equivalent log line from the linux build is

```
g++ -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/build/cythonized/sage/libs/linbox/linbox.o -L/nix/store/5pbx09wbqrmfplri7jgzq4gcpnbcd0nm-givaro-4.0.4/lib -L/nix/store/m4lqi72qdfnkr2vyydl8hr2x1fwhmyhk-linbox-1.5.2/lib -L/build/sage-src-8.3/lib -L/nix/store/f01rhaxdfip9c49k4mhfjgfrwl5lcamn-python-2.7.15/lib -llinbox -llinboxsage -lgivaro -lgmp -lgmpxx -lopenblas -lstdc++ -lpython2.7 -o build/lib.linux-x86_64-2.7/sage/libs/linbox/linbox.so
```

I'm honestly a bit surprised how that works because the openblas lib dir is not passed to the linker. Anyways I think the important difference is `-lopenblas` on linux vs `-lblas` on darwin. Anyways the args passed to gcc are generated in sage's `env.py` starting at line 313. That is done by calling pkgconfig. Since you changed linboxes blas from openblas to blas, that causes the difference. So you probably need to add plain blas as a dependency for sage as well.

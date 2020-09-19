From: "cakexensen" <cakexensen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris fails to find Vulkan or OpenGL libraries
Date: Sat, 19 Sep 2020 16:33:54 +0000
Message-ID: <69037.c695329189@nixpkgs.nixlore.dev>
In-Reply-To: <69037@nixpkgs.nixlore.dev>
References: <69037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69037#issuecomment-695329189
X-GitHub-Login: cakexensen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking in as I'm getting this error but it's not merely cosmetic for me; Lutris fails to run after choking on the missing vulkan libs. Running NixOS 20.03 with nvidia drivers. Here's my nix run output:

    /usr/bin/ldconfig: Can't open cache file /nix/store/xg6ilb9g9zhi2zg1dpi4zcp288rhnvns-glibc-2.30/etc/ld.so.cache
    : No such file or directory
    2020-09-19 12:23:07,335: Failed to get libraries from ldconfig: Command '['/usr/bin/ldconfig', '-p']' returned non-zero exit status 1.
    Traceback (most recent call last):
      File "/nix/store/1k3qgrkpakvdv8px8x68av0q5968w51g-lutris-original-0.5.3/bin/..lutris-wrapped-wrapped", line 33, in <module>
        sys.exit(app.run(sys.argv))
      File "/nix/store/96ff6g3d82pqcc4m34qzdbqv94njjlxn-python3.7-pygobject-3.34.0/lib/python3.7/site-packages/gi/overrides/Gio.py", line 44, in run
        return Gio.Application.run(self, *args, **kwargs)
      File "/nix/store/r94aa2gj4drkhfvkm2p4ab6cblb6kxlq-python3-3.7.6/lib/python3.7/contextlib.py", line 119, in __exit__
        next(self.gen)
      File "/nix/store/96ff6g3d82pqcc4m34qzdbqv94njjlxn-python3.7-pygobject-3.34.0/lib/python3.7/site-packages/gi/_ossighelper.py", line 251, in register_sigint_fallback
        signal.default_int_handler(signal.SIGINT, None)
    KeyboardInterrupt

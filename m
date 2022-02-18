From: "lapp0" <lapp0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Fri, 18 Feb 2022 00:25:03 +0000
Message-ID: <80936.c1043671444@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1043671444
X-GitHub-Login: lapp0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for responding.

@vcunat virtualgl (via `vglconnect` and `vglrun`) is supposed to handle 3D rendering on the server, and then the 2D stuff is rendered on the clients forwarded X server.

@jonringer I did that, but I still have the same error. (`hardware.opengl.extraPackages = [ pkgs.mesa ];`)

Mesa doesn't appear to have that library:
```
 find /nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/share
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/share/drirc.d
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/share/drirc.d/00-mesa-defaults.conf
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/lib
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/lib/libglapi.so
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/lib/libglapi.so.0.0.0
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/lib/libgbm.so.1
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/lib/libgbm.so
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/lib/libgbm.so.1.0.0
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/lib/libglapi.so.0
/nix/store/5j7k2nrgvl6vnichkg4c1fwj1907nvgg-mesa-21.3.5/etc
```

Anything you would recommend to find the missing library?

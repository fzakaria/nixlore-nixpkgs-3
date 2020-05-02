From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave 5.2.0 fails to build after latest update of dependencies: relink 'libinterp/liboctinterp.la' with the above command before installing it
Date: Sat, 02 May 2020 14:53:25 +0000
Message-ID: <86284.c622966023@nixpkgs.nixlore.dev>
In-Reply-To: <86284@nixpkgs.nixlore.dev>
References: <86284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86284#issuecomment-622966023
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>`nix-build '<nixpkgs>' -A octaveFull --check` just failed with a different error this time:
>
>```bash
>patching script interpreter paths in /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0
>checking for references to /build/ in /nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0...
>postPatchMkspecs
>postPatchMkspecs
>derivation '/nix/store/iy8dpkxzpwh8g2yqmxyp5j7s4fl62p54-octave-5.2.0.drv' may not be deterministic: output '/nix/store/7jm8w4qx7akhk8drk12qxaxdf3mvzj3q-octave-5.2.0' differs
>error: build of '/nix/store/iy8dpkxzpwh8g2yqmxyp5j7s4fl62p54-octave-5.2.0.drv' failed
>```
That's actually success, but the build is non-deterministic (which is worse than deterministic, of course, but still a smaller problem)

OK, so I guess I have learned that overriding Python using `withPackages` in Octave build would need some effort to work (but also doesn't solve any practical problem as wrapping is obviously more efficient)

Thanks for the update.

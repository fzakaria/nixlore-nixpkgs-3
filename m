From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt510 binaries broken on 18.03 on non-NixOS
Date: Tue, 15 May 2018 23:15:34 +0000
Message-ID: <38832.c389344074@nixpkgs.nixlore.dev>
In-Reply-To: <38832@nixpkgs.nixlore.dev>
References: <38832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38832#issuecomment-389344074
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing what I believe is the same bug-- although in my case it happens:

* with sandbox enabled
* on CentOS 7

In particular I'm seeing behavior where the following works on NixOS (tested on local laptop and various servers running 18.03) but fails to find the libraries for `uic` on the CentOS box:

(sorry for the beast expression, it "grew" while investigating haha)
```
$ nix build '(let pkgs = import (fetchTarball https://github.com/NixOS/nixpkgs/archive/e0d6edddd7f3df2cecbe24c527f8dc5286564235.tar.gz) {}; in with pkgs; runCommand "sandbox-test" { buildInputs = [ qt5.qtbase ]; } "(echo \"find /:\"; find / || :; echo \"env:\"; env; echo \"LD_DEBUG=all uic --help\"; LD_DEBUG=all uic --help) >& $out")' --option builders ""
```

I've posted the outputs in this gist; https://gist.github.com/2623162b72cbe451dea7e9fa8844834c

The full logs are a bit hefty, the most immediately relevant bits are the `LD_DEBUG=all` portion, which I've split off for easier inspection on the web:

* non-NixOS, fails: https://gist.githubusercontent.com/dtzWill/2623162b72cbe451dea7e9fa8844834c/raw/7723b9547a2718f9ac3d8eeb081205ac3f836925/qtbase-uic-LD_DEBUG.log
* NixOS, succeeds: https://gist.githubusercontent.com/dtzWill/2623162b72cbe451dea7e9fa8844834c/raw/7723b9547a2718f9ac3d8eeb081205ac3f836925/qtbase-uic-local-LD_DEBUG.log (warning 5+MB, sorry :))

As these show, for **some** reason the loader skips the library when it finds it (in the failure case) while the same path is where the loader succeeds otherwise.

Not sure what might cause that, but hopefully this is helpful.  And the same issue as OP :).

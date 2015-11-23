From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium.nix test failure
Date: Mon, 23 Nov 2015 10:43:46 +0000
Message-ID: <11208.c158902018@nixpkgs.nixlore.dev>
In-Reply-To: <11208@nixpkgs.nixlore.dev>
References: <11208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11208#issuecomment-158902018
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-store -r /nix/store/jgis2if9p0p8cb4mhvlpdpi6b6d45hjw-nixos.svg.drv
these derivations will be built:
  /nix/store/jgis2if9p0p8cb4mhvlpdpi6b6d45hjw-nixos.svg.drv
building path(s) ‘/nix/store/gfb0gh7bmx081d2s63ddhgcjfm6wv8v2-nixos.svg’

trying http://nixos.org/logo/nixos.svg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (22) The requested URL returned error: 404 Not Found
error: cannot download nixos.svg from any mirror
builder for ‘/nix/store/jgis2if9p0p8cb4mhvlpdpi6b6d45hjw-nixos.svg.drv’ failed with exit code 1
error: build of ‘/nix/store/jgis2if9p0p8cb4mhvlpdpi6b6d45hjw-nixos.svg.drv’ failed
```

This is an actual problem that old svg logo is gone. cc @aszlig 

Could we just use http://nixos.org/logo/nix-wiki.png ?

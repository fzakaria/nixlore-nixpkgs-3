From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura doesn't build if synctexSupport is set
Date: Tue, 30 Jul 2019 14:07:54 +0000
Message-ID: <65553.c516434993@nixpkgs.nixlore.dev>
In-Reply-To: <65553@nixpkgs.nixlore.dev>
References: <65553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65553#issuecomment-516434993
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3e17fe45223a3734971c8da5a68e4dbe3ebc2c2e
> nix-build -A zathura
> error: build of '/nix/store/avcs1gyl5ymlbs0jhdjgfciww4x7j747-zathura-with-plugins-0.4.3.drv' failed

I notice that I get a different drv on my system (`/nix/store/m2gs7y1m7jj58h837lz7vi2cmqwxs4ji-zathura-with-plugins-0.4.3.drv`), I think you may not be building from the master. IIRC when you run `nix-build -A zathura` it will build from `<nixpkgs>` which may not point to your git checkout. If you want to build expressions from the current directory you need to do
```bash
nix-build . -A zathura
```
nix also can download a tarball with expressions, for example like this:
```bash
nix-build https://github.com/NixOS/nixpkgs/archive/3e17fe45223a3734971c8da5a68e4dbe3ebc2c2e.tar.gz -A zathura
```

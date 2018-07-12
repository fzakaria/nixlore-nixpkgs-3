From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom GUI is not shown
Date: Thu, 12 Jul 2018 13:20:36 +0000
Message-ID: <43350.c404509648@nixpkgs.nixlore.dev>
In-Reply-To: <43350@nixpkgs.nixlore.dev>
References: <43350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43350#issuecomment-404509648
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tadfisher does this reproduce issue too?

```
### bash
$ NIXPKGS_ALLOW_UNFREE=1 \
  nix-shell --pure -I nixpkgs=https://github.com/nixos/nixpkgs/archive/1539167.tar.gz \
            -p zoom-us \
            --run "
               export XDG_RUNTIME_DIR=$XDG_RUNTIME_DIR
               export LD_LIBRARY_PATH=/run/opengl-driver/lib
               zoom-us
            "
```
I've checked that commit 66e18c3 (last revision of old zoom-us expression) launches fine for me with this bash command.

From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Mon, 29 Apr 2019 22:14:27 +0000
Message-ID: <60423.c487762928@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#issuecomment-487762928
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I'm not sure why `sourceRoot = ".";` fixes my issue. Without it, I get this:

```sh
stanislas@nixpsla ~/nixpkgs> nix-build $NIXPKGS -A vscodium
these derivations will be built:
  /nix/store/xjmg1ilpjny59s3pla2f605wc474vk8p-vscodium-1.33.1.drv
building '/nix/store/xjmg1ilpjny59s3pla2f605wc474vk8p-vscodium-1.33.1.drv'...
unpacking sources
unpacking source archive /nix/store/q8kp39vj2ifbl1mzbasf1lhlmjv56nyx-VSCodium_1.33.1_linux-x64.tar.gz
unpacker produced multiple directories
builder for '/nix/store/xjmg1ilpjny59s3pla2f605wc474vk8p-vscodium-1.33.1.drv' failed with exit code 1
error: build of '/nix/store/xjmg1ilpjny59s3pla2f605wc474vk8p-vscodium-1.33.1.drv' failed
```

The archive's architecture is the same though, the top-level directory just has a different name.

From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 21:15:54 +0000
Message-ID: <65017.c512990653@nixpkgs.nixlore.dev>
In-Reply-To: <65017@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#issuecomment-512990653
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fast response. Next try: https://github.com/colemickens/nixcfg/commit/a8a0f80b93a5171e9a40f823b4f98f20b202f1d2

Now I get a collision:
```
these derivations will be built:
  /nix/store/sqnk6c4np671jgvy6hd3wz3hzvclm7ys-opengl-drivers.drv
  /nix/store/vd5lmbmrbx9hf62bjqw3ib5fzcs83r1k-etc-nixos.conf.drv
  /nix/store/r8iyxcdhqx0m39gciwwyhs96nbfh338y-etc.drv
  /nix/store/vh4vblck4216xbsr2lcf8z4zns255rl5-nixos-system-xeep-19.09.git.git.drv
building '/nix/store/sqnk6c4np671jgvy6hd3wz3hzvclm7ys-opengl-drivers.drv'...
collision between `/nix/store/fpbfc4qmzzywnkxl8mqszpqy8bzmp413-mesa-19.1.1-drivers/lib/libGLX_mesa.so.0.0.0' and `/nix/store/f70lgq6yzjybjazkrjpwayhpldgb7681-mesa-drivers+txc-19.1.1/lib/libGLX_mesa.so.0.0.0'
builder for '/nix/store/sqnk6c4np671jgvy6hd3wz3hzvclm7ys-opengl-drivers.drv' failed with exit code 255
```

I feel like I ought to know how to get past this, at this point in my NixOS usage. :/

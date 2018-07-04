From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: init at v1.4.5
Date: Wed, 04 Jul 2018 00:55:40 +0000
Message-ID: <42103.c402331813@nixpkgs.nixlore.dev>
In-Reply-To: <42103@nixpkgs.nixlore.dev>
References: <42103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42103#issuecomment-402331813
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I get `libGL.so` into the mix is through `hardware.opengl.extraPackages`. Don't really know how to apply that in the build process.

```
  hardware = {
    opengl = {
      enable = true;
      extraPackages = with pkgs; [
        libGL
      ];
    };
  };
```

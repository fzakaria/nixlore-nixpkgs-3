From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling texture floats in Mesa
Date: Mon, 20 Mar 2017 19:32:57 +0000
Message-ID: <24116.c287872453@nixpkgs.nixlore.dev>
In-Reply-To: <24116@nixpkgs.nixlore.dev>
References: <24116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24116#issuecomment-287872453
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @vcunat, thanks. I did:

```
  mesa_drivers = (mesa_noglu.override {
    enableTextureFloats = true;
  }).drivers;
```

and nix only recompiled mesa. Anyway I think it can be quite confusing since users (myself included) expect the driver to be OpenGL 3.x or 4.x and texture floats don't look immediately related to this problem. See issue #12380.

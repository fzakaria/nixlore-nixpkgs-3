From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra-ura: init at 407
Date: Wed, 05 Dec 2018 05:46:20 +0000
Message-ID: <51530.c444366703@nixpkgs.nixlore.dev>
In-Reply-To: <51530@nixpkgs.nixlore.dev>
References: <51530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51530#issuecomment-444366703
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the `openra` Nix package also gets this error on Arch, and it seems to be due to hard-coded OpenGL paths. I tried installing [nixGL](https://github.com/guibou/nixGL) to fix this. Running `nixGLNvidia openra-ura` crashes on startup with the error:

```bash
Platform is Linux
Engine version is unplugged-cd82382
Using SDL 2 with OpenGL renderer
X Error of failed request:  BadValue (integer parameter out of range for operation)
  Major opcode of failed request:  151 (GLX)
  Minor opcode of failed request:  3 (X_GLXCreateContext)
  Value in failed request:  0x0
  Serial number of failed request:  92
  Current serial number in output stream:  93
```

(and yes `openra` gets a similar error when started with nixGLNvidia`). My graphics card for future reference is NVIDIA GeForce 1050Ti. My host is using the proprietary driver, version 415.18, with kernel 4.19.6. Nix is installing version 390.25. `lspci -k | grep nvidia` (which I ran to verify the module in use) returned:

```bash
        Kernel driver in use: nvidia
        Kernel modules: nouveau, nvidia_drm, nvidia
```

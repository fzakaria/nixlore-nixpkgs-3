From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Mon, 27 Aug 2018 00:00:43 +0000
Message-ID: <45030.c416082711@nixpkgs.nixlore.dev>
In-Reply-To: <45030@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#issuecomment-416082711
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I just use a local nixpkgs in which I rebase the changes and run `nixos-rebuild` like `nixos-rebuild -I nixpkgs=/home/xps/Downloads/nixpkgs`. As for overriding linuxPackages, I believe it should it should be
```
  nixpkgs = {
    overlays = [
      (self: super: {
        linuxPackages = super.linuxPackages.extend (linuxSelf: linuxSuper: {
          nvidia_x11 = nvidia_beta.linuxPackages.nvidia_x11_beta;
        });
      })
    ];
  };
```

The `disabledModules` and `import` shouldn't be necessary.

Also on 4.19-rc1 `nvidia_x11` and `nvidia_x11_beta` both don't work.

From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: use makeExtensible
Date: Mon, 27 Feb 2017 22:42:43 +0000
Message-ID: <23192.c282881068@nixpkgs.nixlore.dev>
In-Reply-To: <23192@nixpkgs.nixlore.dev>
References: <23192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23192#issuecomment-282881068
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should note that, under the hood, `makeExtensible` uses `fix'`. So exchanging `fix'` for `makeExtensible` is completely backwards compatible, and only adds the `extend` attr (e.g. `__unfix__` hasn't been removed). `makeExtensible` was introduced in #15095 to enable easily overriding the kernel package set:

```nix
pkgs.linuxPackages.extend (self: super: {
  kernel = super.kernel.override {
    kernelPatches = super.kernel.kernelPatches ++ [ pkgs.kernelPatches.ubuntu_fan_4_4 ];
  };
});
```

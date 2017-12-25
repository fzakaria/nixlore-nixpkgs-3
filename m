From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to override some arguments in qemu package.
Date: Mon, 25 Dec 2017 17:56:05 +0000
Message-ID: <33056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33056
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```Nix
nixpkgs.config.packageOverrides = pkgs: {
  qemu_kvm = pkgs.qemu_kvm.override {
    sdlSupport = false;
    pulseSupport = false;
    vncSupport = false;
    spiceSupport = false;
    xenSupport = false;
    usbredirSupport = false;
  };
};

virtualisation.libvirtd = {
  enable = true;
  enableKVM = true;
};
```

It doesn't work...

But this working (only qemu_kvm package, without virtualisation.libvirtd):

```Nix
environment.systemPackages = with pkgs; [
  (
    qemu_kvm.override {
      sdlSupport = false;
      pulseSupport = false;
      vncSupport = false;
      spiceSupport = false;
      xenSupport = false;
      usbredirSupport = false;
    }
  )
];
```

Why?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33056

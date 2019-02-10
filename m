From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: module kernel_config uses removed attribute option
Date: Sun, 10 Feb 2019 07:14:49 +0000
Message-ID: <55415.c462109755@nixpkgs.nixlore.dev>
In-Reply-To: <55415@nixpkgs.nixlore.dev>
References: <55415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55415#issuecomment-462109755
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ck3d yes, sure. Works for me with
```
  boot.kernelPackages = pkgs.linuxPackages_latest.extend (lib.const (ksuper: {
    kernel =
      with import <nixpkgs/lib/kernel.nix> { inherit lib; version = ksuper.kernel.version; };
      ksuper.kernel.override {
        structuredExtraConfig.SND = no;
      };
  }));
```
or
```
  boot.kernelPackages = pkgs.linuxPackages_latest.extend (lib.const (ksuper: {
    kernel =
      ksuper.kernel.override {
        structuredExtraConfig.SND.freeform = "n";
      };
  }));
```
Please, confirm if this solves your problem.

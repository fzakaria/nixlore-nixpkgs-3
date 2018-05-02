From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XMonad results in hash mismatch on nixos-install 18.03.132217
Date: Wed, 02 May 2018 14:12:10 +0000
Message-ID: <39857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39857
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a new nixos installation, usinx

```
[root@nixos:/mnt/etc/nixos/intel-nuc7i7bnh]# NIXOS_CONFIG="/mnt/etc/nixos/intel-nuc7i7bnh/configuration.nix" nixos-install
building the configuration in /mnt/etc/nixos/intel-nuc7i7bnh/configuration.nix...
hash mismatch importing path '/nix/store/mmhdqindrpvg91a2vnrr76vxcn5a4n0x-ghc-8.2.2'; expected hash 'sha256:1ravn0hrqf0rjkz762ha4ci8w628b8sn00p4c6drkk2jfsymad9i', got 'sha256:05wwm501mz9rw9s3mnamnyalllwr03px0yzvg5gapw7qp144vfqa'
cannot build derivation '/nix/store/645k8j2620ijw97bjjn356c4kcnsf2vs-ghc-8.2.2-with-packages.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/061vv3f8ahp7d5p032lnzkdndi776b23-xmonad-with-packages.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9d18zj5c7zj3i2n6qv1mbymmmcyp481z-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mxaj85107xn65bpxfrxbz7r61i3v3z9r-xsession.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/68w0ffy35jsjk0hx34wgcr5z9iv6yjc3-nixos-system-matrix-sidekick-18.03.132217.c56ebaba1b0.drv': 1 dependencies couldn't be built
```

Using xmonad as a window manager tries to get ghc 8.2.2 and there's a hash mismatch error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39857

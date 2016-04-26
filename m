From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mounting /nix/store and updating grub results into unbootable system
Date: Tue, 26 Apr 2016 10:52:39 +0000
Message-ID: <14999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14999
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/install-grub.pl#L117 if `/nix/store` is mounted as not `ro`, then it's accounted for as mount on a different drive.

This renders into unmountable boot as grub config is corrputed for linux kernel:

```
linux ($drive2)//y2jbh18qavl269dmij1frgczxg4lfw4g-linux-4.4.6/bzImage systemConfig=/nix/store/c8djqbq1a0f76zjigpkaq5hzijwbybmp-nixos-system-lugano-2-16.03.616.4ac4b35 init=/nix/store/c8djqbq1a0f76zjigpkaq5hzijwbybmp-nixos-system-lugano-2-16.03.616.4ac4b35/init intel_iommu=off hugepages=4096 panic=60
```

While we don't support setting `/nix/store` as rw, I think this should be fixed regardless as it holds on assumption that might not be true on other cases.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14999

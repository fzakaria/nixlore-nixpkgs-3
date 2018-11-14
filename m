From: "ryanfitzsimon" <ryanfitzsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use nvidia_x11 from different channel on 1809
Date: Wed, 14 Nov 2018 13:23:22 +0000
Message-ID: <49139.c438659903@nixpkgs.nixlore.dev>
In-Reply-To: <49139@nixpkgs.nixlore.dev>
References: <49139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49139#issuecomment-438659903
X-GitHub-Login: ryanfitzsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're interested in this because you want to use the Vulkan beta driver, things get a bit more involved.

It uses a different naming convention, so calling generic naively won't work, and the derivations for settings and persistenced both reference the main nvidia package.

```nix
{
  nvidiaPackages.beta =
  let
    vulkanBeta = (generic {
      version = "396.54";
      sha256_64bit = "1yip01hwcqiipf4zzm6ynimpqaqkvz5zpf0ixxf66q2g6rdpgz4l";
      settingsSha256 = "0hddma11y1z4hm3vrbjjnlkxg69rnwr5xc83r78qjbmz10zii5kw";
      persistencedSha256 = "0m7pfx0ypih3n28mgx4h9hfryvjnwsl2w78j4cq9fhc4ry6zjlbj";
    }).overrideAttrs (old: {
      src = self.fetchurl {
        name = "NVIDIA-Linux-x86_64-396.54.09.run";
        url = "https://developer.nvidia.com/linux-3965409";
        sha256 = "1yip01hwcqiipf4zzm6ynimpqaqkvz5zpf0ixxf66q2g6rdpgz4l";
      };
    });
  in
  vulkanBeta // {
    settings = vulkanBeta.passthru.settings.overrideAttrs (oldSettings: {
      postPatch = self.lib.optionalString vulkanBeta.useProfiles ''
        sed -i 's,/usr/share/nvidia/,${vulkanBeta.bin}/share/nvidia/,g' src/gtk+-2.x/ctkappprofile.c
       '';
      buildInputs = (builtins.filter (x: x.name != vulkanBeta.name) oldSettings.buildInputs) ++ [ vulkanBeta ];
    });
    persistenced = vulkanBeta.passthru.persistenced.overrideAttrs (oldPersistenced: {
      postFixup = ''
        patchelf --set-rpath "$(patchelf --print-rpath $out/bin/nvidia-persistenced):${vulkanBeta}/lib" \
          $out/bin/nvidia-persistenced
      '';
    });
  };
}
```

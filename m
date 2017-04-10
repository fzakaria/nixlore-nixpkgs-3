From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Mon, 10 Apr 2017 17:45:09 +0000
Message-ID: <24711.c293025127@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-293025127
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm so stupid. I ran lsmod on the intel build. Here is the output from the Nvidia build.
```

# lsmod | grep nvidia
nvidia_drm             49152  0
nvidia_modeset        782336  1 nvidia_drm
nvidia_uvm            618496  0
nvidia              12070912  2 nvidia_modeset,nvidia_uvm
drm_kms_helper        122880  2 i915,nvidia_drm
drm                   286720  4 i915,nvidia_drm,drm_kms_helper
i2c_core               53248  10 i2c_hid,i2c_designware_core,i2c_algo_bit,nvidia,videodev,elan_i2c,i2c_designware_platform,i915,drm_kms_helper,drm
```

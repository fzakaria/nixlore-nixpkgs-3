From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding undetected screen resolution is broken in nixos-unstable
Date: Thu, 06 Jul 2017 11:52:30 +0000
Message-ID: <27168.c313374567@nixpkgs.nixlore.dev>
In-Reply-To: <27168@nixpkgs.nixlore.dev>
References: <27168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27168#issuecomment-313374567
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I am using KMS, if I'm not mistaken:
``01:05.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] RS880 [Radeon HD 4200]``
```
lsmod | grep radeon
radeon               1466368  3
ttm                    86016  1 radeon
drm_kms_helper        122880  1 radeon
drm                   294912  6 radeon,ttm,drm_kms_helper
i2c_algo_bit           16384  1 radeon
i2c_core               53248  5 i2c_piix4,i2c_algo_bit,radeon,drm_kms_helper,drm
```

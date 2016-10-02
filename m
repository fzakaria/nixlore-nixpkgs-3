From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add AMDGPU-PRO driver
Date: Sun, 02 Oct 2016 22:53:17 +0000
Message-ID: <18861.c251001910@nixpkgs.nixlore.dev>
In-Reply-To: <18861@nixpkgs.nixlore.dev>
References: <18861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18861#issuecomment-251001910
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build for 32-bit kernel, it fails with:

```
$ nix-build -A pkgsi686Linux.linuxPackages.amdgpu-pro
...
installing
rm: cannot remove '/nix/store/8yjdr38353v3yrbp0ig08b4sjd3spa4i-amdgpu-pro-16.30-4.4.23/lib/xorg': No such file or directory
```

but I suppose that's such a rare combination that we could just mark it `meta.broken` or something.

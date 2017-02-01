From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Wed, 01 Feb 2017 14:10:20 +0000
Message-ID: <22241.c276666091@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-276666091
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat AMD has been updating this driver a several times a year, so hopefully the next release will support newer kernels.  Also if by some miracle they get merged upstream this may become userspace only.

@abbradar `postFixup` is patching the manifests to nix store paths, and doing some really sketchy replacement of `/usr/lib/` paths in string literals.  The module creates `/run/lib` (in the activation script) for this purpose.  I should actually go and verify this is still needed with 16.60.

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please help: how to pin the kernel version?
Date: Wed, 30 Oct 2019 02:44:11 +0000
Message-ID: <72130.c547714872@nixpkgs.nixlore.dev>
In-Reply-To: <72130@nixpkgs.nixlore.dev>
References: <72130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72130#issuecomment-547714872
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offending line is:
```
assertion = (config.boot.kernelPackages.kernel.features or { efiBootStub = true; }) ? efiBootStub;
```
kernel.features contains a set initially, so when the merge takes place, it's trying to concatenate a list and set.

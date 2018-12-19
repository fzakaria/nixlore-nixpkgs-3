From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu driver failed to initialize
Date: Wed, 19 Dec 2018 00:12:16 +0000
Message-ID: <52430.c448420294@nixpkgs.nixlore.dev>
In-Reply-To: <52430@nixpkgs.nixlore.dev>
References: <52430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52430#issuecomment-448420294
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like linux-firmware might be out of date: my broken `amdgpu.ko` references `firmware=amdgpu/polaris11_k_mc.bin` which AFAICT was added in https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=6cca1381f328e7df55ae8bb8ac515b945d35f9f5.

From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable initrd modules required by cryptsetup --kernel-crypto
Date: Fri, 07 Jun 2019 17:58:35 +0000
Message-ID: <42163.c499981248@nixpkgs.nixlore.dev>
In-Reply-To: <42163@nixpkgs.nixlore.dev>
References: <42163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42163#issuecomment-499981248
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for your detailed analysis. :+1:

Oh, LUKS2! Seems the userspace API is indeed needed for LUKS2 but not LUKS1. I'll try to adapt the `installer.luksroot` test and fix this issue. There are probably just some `algif_*` modules missing.

From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.openafs: sign kernel module
Date: Tue, 29 Dec 2026 14:12:04 +0000
Message-ID: <605838.c8188292073@nixpkgs.nixlore.dev>
In-Reply-To: <605838@nixpkgs.nixlore.dev>
References: <605838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605838#issuecomment-8188292073
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229141204.OUKr4PxuWSHytdAUH_HxFuUgTyCH2FzBV7G7lWfgFrY@z>

@andersk should I add the xz args `--check=crc32 --lzma2=dict=1MiB` to this PR?

Hmm, after looking at https://www.kernel.org/doc/html/latest/staging/xz.html#:~:text=xz%20%2D%2Dthreads%3D1%20%2D%2Dcheck%3Dcrc32%20%2D%2Dlzma2%3Ddict%3D512KiB%20inputfile, I should fix this PR to use

```text
xz --threads=1 --check=crc32 --lzma2=dict=512KiB inputfile
```

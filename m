From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: 4.1.0 -> 4.2.0, including patch for minor CVE-2019-15890
Date: Mon, 30 Dec 2019 10:06:09 +0000
Message-ID: <76065.c569632713@nixpkgs.nixlore.dev>
In-Reply-To: <76065@nixpkgs.nixlore.dev>
References: <76065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76065#issuecomment-569632713
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, qemu is already updated to 4.1 in unstable, but libvirt is still 5.4.0. so I'll mention it here.

Using some vpindex hyper-v enlightement with qemu > 4.0 and libvirt < 5.6.0 will result in this error:

"error: unsupported configuration: host doesn't support hyperv 'vpindex' feature"

Many other enlightements depend on vpindex presence.

It probably worth its own issue, but I just want to bring attention.

https://www.redhat.com/archives/libvir-list/2019-July/msg01642.html

From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 4.0.0 -> 4.1.0
Date: Fri, 20 Sep 2019 07:53:09 +0000
Message-ID: <66775.c533449834@nixpkgs.nixlore.dev>
In-Reply-To: <66775@nixpkgs.nixlore.dev>
References: <66775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66775#issuecomment-533449834
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if it's worth a separate issue, so I'll just mention it here.

Note that you'll get `error: unsupported configuration: host doesn't support hyperv 'vpindex' feature` error if you have `vpindex` enabled in libvirt vm. This is due to some incompatibility with libvirt <4.6 and qemu>4.0. Upgrading to libvirt >4.6 (nixpkgs contains 4.4) or downgrading qemu to 4.0 should solve the problem.

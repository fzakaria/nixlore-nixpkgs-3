From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon issue with latest kernel?
Date: Sun, 08 Oct 2017 23:23:40 +0000
Message-ID: <30188.c335046314@nixpkgs.nixlore.dev>
In-Reply-To: <30188@nixpkgs.nixlore.dev>
References: <30188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30188#issuecomment-335046314
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this issue. 

* AMD A10-7850K APU with Radeon(TM) R7 Graphics

I've tried @ 8d7bbe250a0b9bb6b697c7ed9abb15a0f2612764:

* 4.13, kernel=amdgpu, x11=modesetting
* 4.13, kernel=amdgpu, x11=amdgpu
* 4.13, kernel=amdgpu, x11=amdgpu-pro

* 4.9, kernel=amdgpu, x11=modesetting
* 4.9, kernel=amdgpu, x11=amdgpu
* 4.9, kernel=amdgpu, x11=amdgpu-pro

All the above fail with a GPU stall in kernel.

The last version that worked for me is kernel 4.12.14 at 964672dde516d1b9a5d2248db33253dc36fdb7db~1. 

* 4.12.14, kernel=amdgpu, x11=amdgpu

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add AMDGPU-PRO driver
Date: Wed, 28 Sep 2016 13:44:03 +0000
Message-ID: <18861.c250170327@nixpkgs.nixlore.dev>
In-Reply-To: <18861@nixpkgs.nixlore.dev>
References: <18861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18861#issuecomment-250170327
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Well, the kernel module seems to be a similar to what's in linux, with changes needed to build with dkms for linux-4.4, and some new features and device support that haven't been merged yet.

The proprietary user-space actually sort-of works with the amdgpu driver in linux-4.7, but there are some nasty surprises: notably, fences don't work in Vulkan.

It would be nice if the kernel module was called amdgpu-pro.ko, but is it worth the trouble and extra patches?

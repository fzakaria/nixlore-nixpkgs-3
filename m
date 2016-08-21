From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add xf86-video-amdgpu
Date: Sun, 21 Aug 2016 14:18:46 +0000
Message-ID: <17682.c241260252@nixpkgs.nixlore.dev>
In-Reply-To: <17682@nixpkgs.nixlore.dev>
References: <17682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17682#issuecomment-241260252
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @abbradar The kernel option just enables experimental support for certain GPUs in amdgpu.  They are fully supported in radeon, so it's probably best to leave upstream defaults.  They may eventually remove the option or enable it by default, and most people with new GPUs won't need to set it.

As for blacklisting radeon, I think that's a reasonable way to do it, you'll just obviously need to be careful that nobody adds amdgpu to the default video driver list.

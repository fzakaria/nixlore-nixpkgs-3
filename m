From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Mon, 14 Oct 2019 05:07:17 +0000
Message-ID: <66601.c541504203@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-541504203
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ninlives 
> What's the issue if prime.sync and prime.offload are both enabled? Seems to work fine on my device...

`prime.offload` is about on-demand usage of nvidia via environment variables `__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia`, while `prime.sync` is about constant usage of nvidia. This is just pointless to use them both at same time since `prime.sync` already makes your system always use nvidia.

From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Fri, 03 Mar 2017 04:04:22 +0000
Message-ID: <22241.c283859805@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-283859805
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ninegua It looks like 4.9 is still the default in master.  Do you have anything in your config that would override that, such as `boot.kernelPackages = pkgs.linuxPackages_latest`?

If so, just remove it.  If not, maybe post your config?

We could add something to the amdgpu-pro module to set 4.9 as the default kernel, but that wouldn't help if it's overridden.  We could also add an assert for 4.9 until we get it fixed.  Then you'd at least get a more helpful error.

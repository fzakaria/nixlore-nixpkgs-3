From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add 'newlib' libc as extra libc
Date: Wed, 28 Nov 2018 19:11:17 +0000
Message-ID: <47533.c442568139@nixpkgs.nixlore.dev>
In-Reply-To: <47533@nixpkgs.nixlore.dev>
References: <47533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47533#issuecomment-442568139
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! I will look into a fix for this. I think the issue might actually be from GCC. We build GCC with "--disable-multilib" by default. But I think we will need multilib gcc here as not all platforms are going to support hardware floating point.

I've opened #51184 to track this.

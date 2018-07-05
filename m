From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add pkgsCross & pkgsLocal
Date: Thu, 05 Jul 2018 17:39:35 +0000
Message-ID: <42874.c402799436@nixpkgs.nixlore.dev>
In-Reply-To: <42874@nixpkgs.nixlore.dev>
References: <42874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42874#issuecomment-402799436
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Well, requesting upstreams to make major changes to their build systems to have objects built for different architectures built separately isn't something we should do, but rather accommodate what they need.

For instance, as an U-Boot developer, let's say I'm hacking on some of the 64-bit Allwinner boards that some day in the future might have parts of the early boot code written in ARM code (thus requiring an ARM compiler) due to space constraints. To me it would be a complete implementation detail whether the early boot code is ARM or aarch64, all that I want or need is that `make pine64_defconfig; make all` compiles the thing from scratch when hacking on it, just like it does with any other board U-Boot supports.

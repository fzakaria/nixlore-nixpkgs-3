From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] MacOS support for gn and v8_6_x
Date: Sat, 09 Dec 2017 19:45:53 +0000
Message-ID: <30419.c350500839@nixpkgs.nixlore.dev>
In-Reply-To: <30419@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419#issuecomment-350500839
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately not, initially I didn't notice the build failed ... and lately haven't got time to get it fixed.

The problem is the sha256 of the apple_apsl dependency, which is now downloaded from dynamic svn tarball as suggested by @Mic92 above. Yet the sha256 differs every now and then as the tarball is created with "current" timestamps, not original ones. Hence it's different even though the content is unchanged.

A solution might be to just fetch the content of those two or three files needed.
But haven't yet found the time to do so (as I'm not normally on a Mac)

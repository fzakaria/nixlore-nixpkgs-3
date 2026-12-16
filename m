From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_xanmod_latest.kernel: `mtime` is not preserved so `KBUILD_BUILD_TIMESTAMP` gets a default value of Jan 1, 1980
Date: Wed, 16 Dec 2026 10:13:19 +0000
Message-ID: <599982.c7766989647@nixpkgs.nixlore.dev>
In-Reply-To: <599982@nixpkgs.nixlore.dev>
References: <599982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599982#issuecomment-7766989647
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release tarballs are generally problematic (see the XZ incident) and most git forges' tarballs are not guaranteed to retain their hash; if the forge changes their tar or compressor implementation, it'll return a different hash.

***

I'd like to have SOURCE_DATE_EPOCH be part of a source's "version" that gets updated on bumps but to realistically gain adoption, that'd require a sort of standard on how to declare it and generic support in the automatic updaters.

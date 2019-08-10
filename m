From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Updated fix for Perl programs on Darwin
Date: Sat, 10 Aug 2019 21:48:14 +0000
Message-ID: <66446.c520181977@nixpkgs.nixlore.dev>
In-Reply-To: <66446@nixpkgs.nixlore.dev>
References: <66446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66446#issuecomment-520181977
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think it’s just a matter of patching, though. On my system the shebang line for the `biber` built from the latest Nixpkgs master is almost 50 KB (while the maximum macOS will tolerate is 512 bytes). I’m not sure how we’d get around this without introducing a wrapper. Can you be more specific about how we could just patch biber to fix it on macOS? `patchShebangs` doesn’t do anything to improve the length of the shebang line.

(The shebang line for exiftool contains a lot of redundant `-I` options, so it could be manipulated via `sed` to be less than 512 characters. But this approach is brittle and it wouldn’t work for biber anyway.)

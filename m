From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kill libiconvOr*
Date: Thu, 05 Feb 2015 09:35:20 +0000
Message-ID: <6166.c73018299@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73018299
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Renaming the main thing to `libiconv` looks good, as I've seen people passing that instead of `libiconvOrNull` simply because "the package wanted libiconv".
- I'm unsure about whether it should be `null` or `glibc` on platforms with glibc. I guess it shouldn't hurt to pass glibc twice.
- I fear that `-liconv` will fail with glibc, as there's no such library https://github.com/NixOS/nixpkgs/pull/6166/files#diff-c18bcca179782925aa2d0af14aaea206R15

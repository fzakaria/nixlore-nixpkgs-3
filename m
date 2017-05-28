From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: strongswan depends on GCC
Date: Sun, 28 May 2017 15:06:02 +0000
Message-ID: <26159.c304520674@nixpkgs.nixlore.dev>
In-Reply-To: <26159@nixpkgs.nixlore.dev>
References: <26159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26159#issuecomment-304520674
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dontPatchELF = true;` leads to RPATHS not being shrinked, though I'm not sure how it gets stuff like `${gcc}/libexec/gcc/x86_64-unknown-linux-gnu/5.4.0` into RPATH anyway.

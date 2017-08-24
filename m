From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdfcrop, contained in texlive's collection-binextra misses a runtime dependency to ghostscript
Date: Thu, 24 Aug 2017 16:46:23 +0000
Message-ID: <28411.c324691764@nixpkgs.nixlore.dev>
In-Reply-To: <28411@nixpkgs.nixlore.dev>
References: <28411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28411#issuecomment-324691764
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to mention it here, but we don't need to "generate a patch file" or anything like that as I thought, we can just run sed commands or something, and it's actually somewhat common to do so as I found out recently. So this is an easy fix, just now need to figure out the file structure of the `collection-binextra` package and find out where pdfcrop lies in it. 🙂

Edit: No need for using sed, can just use [`substituteInPlace`](https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions) instead.

From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldWrapper tries to call non-existent binary when cross compiling
Date: Wed, 18 Jan 2017 16:48:50 +0000
Message-ID: <11834.c273530989@nixpkgs.nixlore.dev>
In-Reply-To: <11834@nixpkgs.nixlore.dev>
References: <11834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11834#issuecomment-273530989
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dvc94ch did you look at what we do on darwin to use clang/llvm systemwide? I think we have quite a bit of badly conditioned logic in individual derivations that asks for `stdenv.isDarwin` when it really should be `stdenv.isLLVM` but that should be a fairly easy fix.

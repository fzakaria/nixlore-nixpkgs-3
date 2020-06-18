From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.pkgsCross.raspberryPi.stdenv works but not pkgs.pkgsCross.raspberryPi.clangStdenv
Date: Thu, 18 Jun 2020 11:47:54 +0000
Message-ID: <61205.c645964870@nixpkgs.nixlore.dev>
In-Reply-To: <61205@nixpkgs.nixlore.dev>
References: <61205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61205#issuecomment-645964870
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured the error is that stdenv.hostPlatform.useLLVM is undefined, but it should be true. changing `useLLVM = stdenv.hostPlatform.useLLVM or false;` to `useLLVM = stdenv.hostPlatform.useLLVM or true;` in `pkgs/development/compilers/llvm/7/compiler-rt.nix` allow this project to compile. I will take a look at why it is undefined.
Strange, it seem that useLLVM is never defined out of test. I suppose someone with a better knowledge in llvm can help you.

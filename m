From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang on OSX doesn't output DWARF symbols like the one shipped with OSX
Date: Sat, 15 Dec 2018 05:53:21 +0000
Message-ID: <52148.c447540078@nixpkgs.nixlore.dev>
In-Reply-To: <52148@nixpkgs.nixlore.dev>
References: <52148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52148#issuecomment-447540078
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, we use a dummy dsymutil script due to Apple not releasing the original source. This is found here:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/cctools/port.nix#L95-L100

and

https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/binutils/default.nix#L30

.

llvm has its own version that should be available to us soon. I'm not sure which version it is first released in.

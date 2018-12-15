From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang on OSX doesn't output DWARF symbols like the one shipped with OSX
Date: Sat, 15 Dec 2018 06:45:53 +0000
Message-ID: <52148.c447542747@nixpkgs.nixlore.dev>
In-Reply-To: <52148@nixpkgs.nixlore.dev>
References: <52148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52148#issuecomment-447542747
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dsymutil is for MACH-O binaries only. I think OSX is the only place where those are used. You can do something similar on Linux with objcopy though:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/separate-debug-info.sh#L31

But this is a good reminder that we need to get the separate debug symbols to work on MacOS as well.

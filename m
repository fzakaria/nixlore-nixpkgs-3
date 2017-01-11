From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: New package
Date: Wed, 11 Jan 2017 13:01:21 +0000
Message-ID: <19020.c271862591@nixpkgs.nixlore.dev>
In-Reply-To: <19020@nixpkgs.nixlore.dev>
References: <19020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19020#issuecomment-271862591
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The wrapper-script for clang-tidy does not set the -system and -idirafter compiler flags, which libtooling will need to locate the local system headers (like iostream).

@marvin2k Thanks for pointing that out. The executables are [generated](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/clang-tools/default.nix#L19) using the [`makeWrapper`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh) shell function. That function accepts an argument [`--add-flags`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L72-L76) which could be used to pass those extra arguments to `clang-tidy`. However, that would pin `clang-tidy` to one particular standard library implementation (e.g. libstdc++ vs. libc++). I don't know whether that is desirable.

> Additionally I'm having trouble to have clang-tidy load flags from the compile_commands.json. I can see open/read from the file using strace, but the flags are not applied. Am not sure what is going wrong here...

I'm afraid I don't know enough of the inner workings of `clang-tidy` to help you with that.

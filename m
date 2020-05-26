From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.gcc fails to build for Raspberry Pi
Date: Tue, 26 May 2020 18:41:50 +0000
Message-ID: <88956.c634205613@nixpkgs.nixlore.dev>
In-Reply-To: <88956@nixpkgs.nixlore.dev>
References: <88956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88956#issuecomment-634205613
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably from https://github.com/NixOS/nixpkgs/blob/72066757c8bd31cc592914cb944f8d7da569d741/pkgs/development/compilers/gcc/builder.sh#L244-L251. Any `patchelf --print-rpath` call will fail like that on static executables. We need to have a fallback.

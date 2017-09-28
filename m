From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding Clang to the buildInputs breaks G++/GCC linkage step
Date: Thu, 28 Sep 2017 22:09:47 +0000
Message-ID: <29877.c332977890@nixpkgs.nixlore.dev>
In-Reply-To: <29877@nixpkgs.nixlore.dev>
References: <29877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29877#issuecomment-332977890
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej  Is there a reason to have 2 wrapped compilers in a build environment? (and use both of them)

When including the clang wrapper `clang` and `clang++` will work as expected, same for builds that use `cc` or `c++`. Otherwise the build probably only links against libclang or something in which case the unwrapped version should be used. (the wrapper doesn't have any libraries)

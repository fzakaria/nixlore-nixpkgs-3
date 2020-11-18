From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Wed, 18 Nov 2020 15:26:39 +0000
Message-ID: <64319.c729754035@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-729754035
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied, thanks! Although I'm confused why the `sha256` of `clingSrc` changed in your patch...

I think the only outstanding issue now is whether to worry about the C++ standard library version. I know that GCC and LLVM sometimes have differing levels of support for C++ features, especially for newer standards. I don't know if this will matter to the extent that a Cling user will care about which C++ stdlib the interpreter is linked against. Considering everything seems to work right now with libstdc++, maybe we can merge this now and worry about libc++ support later?

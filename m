From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Thu, 11 Jul 2019 23:36:02 +0000
Message-ID: <64319.c510691243@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-510691243
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm The issue with overriding `src` can be addressed. Expression for llvm/clang needs to be changed to use `$src` environment variable instead of `${src}` string interpolation. Your way is fine to start with.

I do appreciate your wrapper idea, it should work too. I gives some extra complexity when overriding things, but other than that it's a viable option.

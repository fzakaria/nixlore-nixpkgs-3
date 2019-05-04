From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublimetext3 fails to run
Date: Sat, 04 May 2019 02:35:08 +0000
Message-ID: <60807.c489286840@nixpkgs.nixlore.dev>
In-Reply-To: <60807@nixpkgs.nixlore.dev>
References: <60807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60807#issuecomment-489286840
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current working hypothesis is that when we call `dlopen` in the `LD_PRELOAD`ed `libredirect.so`, the dynamic linker tries to load `libcairo.so` and uses the `rpath` of `libredirect.so`, instead of the Sublime’s one, which contains `${cairo}/lib`.

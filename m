From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing __sincos header on macOS
Date: Thu, 16 Nov 2017 20:06:39 +0000
Message-ID: <31725.c345046976@nixpkgs.nixlore.dev>
In-Reply-To: <31725@nixpkgs.nixlore.dev>
References: <31725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31725#issuecomment-345046976
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think our math.h is from like 10.7, because Apple stopped releasing libm after that. Is it possible that `__sincos` was added since then? I assumed math.h didn't change very often so it wouldn't matter that we were on an old version. We could patch one-offs in like this, or look for a more sustainable solution, but it's tricky.

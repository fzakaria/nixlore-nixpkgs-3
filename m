From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build of linuxPackages.perf
Date: Thu, 18 Jan 2018 23:56:33 +0000
Message-ID: <34017.c358821844@nixpkgs.nixlore.dev>
In-Reply-To: <34017@nixpkgs.nixlore.dev>
References: <34017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34017#issuecomment-358821844
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, author of the patch seems to think it's a mistake: https://patchwork.kernel.org/patch/9676649/

Not so much setting `ARCH` but rather setting `ARCH` to the wrong value (with respect to the headers used, although I'm not sure how in the non-cross situation we mange to get this wrong!).

So... maybe only set `ARCH` on cross?

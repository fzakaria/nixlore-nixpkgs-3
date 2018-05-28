From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto fonts and tools: update to newer tagged releases
Date: Mon, 28 May 2018 01:14:01 +0000
Message-ID: <31543.c392394764@nixpkgs.nixlore.dev>
In-Reply-To: <31543@nixpkgs.nixlore.dev>
References: <31543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31543#issuecomment-392394764
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian's package is smaller because they are not including extra weights or unhinted fonts. Originally, Noto only offered the weights `{Regular,Bold,Light,Italic,BoldItalic,LightItalic}` (46MB), but now we have `{,Extra,Semi}Condensed` also (260MB). @benley Would it be alright with you if I limited `noto-fonts` to just the "ordinary" weights and put the extra weights in `noto-fonts-extra`? I think it would be OK to include the unhinted fonts for better Unicode coverage at the expense of the extra 20MB, but I think the extra weights are prohibitively large for the default configuration.

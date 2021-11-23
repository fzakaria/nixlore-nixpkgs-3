From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Tue, 23 Nov 2021 09:39:03 +0000
Message-ID: <79303.c976335854@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-976335854
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't decided if `NIX_CFLAGS_COMPILE` good or not. But another case where it causes confusion is generating compilation database aka `compile_commands.json` for IDE. Build systems (e.g. cmake) write explicitly passed compiler flags to `compile_commands.json` and miss `NIX_CFLAGS_COMPILE`. At least, a documented workaround should be provided for major build systems (avoiding patching sources). Indirectly related to #79302.

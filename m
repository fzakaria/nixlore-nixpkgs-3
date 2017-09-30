From: "AmatCoder" <AmatCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mednaffe: 0.8 -> 0.8.6, drop autoreconfHook, drop g_strdup() from patch
Date: Sat, 30 Sep 2017 13:25:48 +0000
Message-ID: <29855.c333308467@nixpkgs.nixlore.dev>
In-Reply-To: <29855@nixpkgs.nixlore.dev>
References: <29855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29855#issuecomment-333308467
X-GitHub-Login: AmatCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko 
First, thanks for update this, really appreciated :)

But **g_strdup()** function was required because _binpath_ is freed at shutdown and it can not be a literal but a allocated string (see #15688).
Alternatively you can remove any **g_free(gui->binpath)** from source.

Also, out of curiosity, why autoreconfHook? It does not seem necessary for release versions.

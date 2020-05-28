From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Thu, 28 May 2020 18:00:58 +0000
Message-ID: <73795.c635505601@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-635505601
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee

> @jtojnar Ah, right. If the concern is that user provided fontconfig config files will be incompatible between versions then would it be possible to include some `50-versioned-user.conf` in the package that contains something like

The issue with that is that there would be no way of disabling those includes, other than by rebuilding fontconfig. The only way forward I see is having home-manager set `FONTCONFIG_FILE` environment variable pointing to its own `fonts.conf`.

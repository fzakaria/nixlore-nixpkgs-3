From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nox: fix darwin build
Date: Tue, 02 May 2017 05:06:33 +0000
Message-ID: <25414.c298498372@nixpkgs.nixlore.dev>
In-Reply-To: <25414@nixpkgs.nixlore.dev>
References: <25414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25414#issuecomment-298498372
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /cc @FRidh I noticed that setuptools tried to download dependencies at build time. The distutils.cfg is supposed to prevent that but, I don't see it referenced anywhere.

That's the first time I see we have that. But as far as I know it isn't used anywhere. For installation we pass `--no-index` to `pip` so it shouldn't attempt to download anything. It might indeed be the case that during building setuptools tries. This is something to investigate.

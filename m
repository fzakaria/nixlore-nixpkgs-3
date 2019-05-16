From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a libpq package
Date: Thu, 16 May 2019 17:27:00 +0000
Message-ID: <61580.c493159322@nixpkgs.nixlore.dev>
In-Reply-To: <61580@nixpkgs.nixlore.dev>
References: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-493159322
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO it would be strictly better to simply disable systemd support unilaterally if `stdenv.hostPlatforms.isMusl == true` and simply put that in the default `generic` expression, and also clean up `.lib` as I explained earlier.

@thoughtpolice What you propose sounds like a good plan to me.

One question though:

Are there situations where some programs may want to use only the postgresql server _libraries_?

E.g. should there be `postgresql.lib` (being essentially `libpq`, as you suggest), and e.g. `postgresql.server-lib` (for programs that use server libs but don't need the binaries)? Or is that an uncommon use case that can be handled later, if somebody needs it in the future?

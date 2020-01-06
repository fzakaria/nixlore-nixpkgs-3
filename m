From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blast: init at 2.10.0
Date: Mon, 06 Jan 2020 14:17:25 +0000
Message-ID: <61430.c571153901@nixpkgs.nixlore.dev>
In-Reply-To: <61430@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430#issuecomment-571153901
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cannot find Entrez EDirect esearch

Ah, yes, that is a tool that must be installed separately. Currently, there is no nix package for it, though.

> It looks like there are some hard coded /bin/... paths in the script.

Aargh, this package really does want to use `/bin/rm` all the time for no good reason.

They also set `$PATH` to include some internal paths (`export PATH=/bin:/usr/bin:/am/ncbiapdata/bin:$HOME/edirect:$PATH).

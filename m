From: "Kmeakin" <Kmeakin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: check for env vars
Date: Mon, 02 Jul 2018 19:16:00 +0000
Message-ID: <42677.c401906123@nixpkgs.nixlore.dev>
In-Reply-To: <42677@nixpkgs.nixlore.dev>
References: <42677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42677#issuecomment-401906123
X-GitHub-Login: Kmeakin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg ~/.compose-cache is the default location, so if it has not been set by the user, other applications (e.g [compose (5)](https://www.x.org/archive/X11R7.5/doc/man/man5/Compose.5.html)) will read from ~/.compose-cache. This patch would have no effect unless the user specifically exports XCOMPOSECACHE.
I also think we should in general try not to change things from the upstream default, as it can cause confusion and inconsistent behavior between distros.

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golly: not drawing center area
Date: Wed, 22 Mar 2017 13:52:36 +0000
Message-ID: <24204.c288404424@nixpkgs.nixlore.dev>
In-Reply-To: <24204@nixpkgs.nixlore.dev>
References: <24204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24204#issuecomment-288404424
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh how interesting. Apparently, Golly uses OpenGL in some complicated way: the drawing works for me with `DRI_PRIME=1` but not without (i.e. it works via `nouveau` but not via `i965`/`modesetting`).

Maybe takin upstream beta release from their Git will help, no idea. Will try at some point.

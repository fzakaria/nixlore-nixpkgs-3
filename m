From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: make it possible / document how to override steamrt dependencies
Date: Wed, 27 Jun 2018 14:53:01 +0000
Message-ID: <32881.c400701870@nixpkgs.nixlore.dev>
In-Reply-To: <32881@nixpkgs.nixlore.dev>
References: <32881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32881#issuecomment-400701870
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthew-piziak You need to set the LD_LIBRARY_PATH to `/lib:$LD_LIBRARY_PATH` before starting the game with steam-run or set `LD_LIBRARY_PATH=/lib:$LD_LIBRARY_PATH %command%` as launch option for the game in steam. Otherwise it will take the zlib from the steam runtime, which has an older version of zlib.

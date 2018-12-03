From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mythes: doesn't build on master
Date: Mon, 03 Dec 2018 22:37:12 +0000
Message-ID: <51297.c443897429@nixpkgs.nixlore.dev>
In-Reply-To: <51297@nixpkgs.nixlore.dev>
References: <51297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51297#issuecomment-443897429
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, as it turns out `libtinfo` is actually a symlink to `libncursesw`. The binaries and libraries in `hunspell` are linked with the latter so there shouldn't be a need to also link `libtinfo` separately (in `hunspell` itself and / or in its downstream dependencies)?

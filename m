From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr v52: build on Hydra
Date: Thu, 07 Nov 2019 19:34:50 +0000
Message-ID: <72969.c551230510@nixpkgs.nixlore.dev>
In-Reply-To: <72969@nixpkgs.nixlore.dev>
References: <72969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72969#issuecomment-551230510
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>[danbst@station:~/dev/nixpkgs]$ env -i DISPLAY=:0 ./result/bin/firefox --no-remote
>Segmentation fault (core dumped)

And what about the same, but from a freshly created user? And with LOCALE_ARCHIVE actually set (to prevent defaulting to /run/current-system/… or something like that)

(I am a bit scared of the idea that we have something that breaks binary compatibility and that we cannot track down easily)

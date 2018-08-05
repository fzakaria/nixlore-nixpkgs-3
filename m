From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 18.1.5->18.1.2 [revert]
Date: Sun, 05 Aug 2018 22:43:12 +0000
Message-ID: <44383.c410553944@nixpkgs.nixlore.dev>
In-Reply-To: <44383@nixpkgs.nixlore.dev>
References: <44383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44383#issuecomment-410553944
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would seem there's no reason to revert now, instead we should look into deleting the mesa cache on upgrade possibly.
See @corngood 's comment near the bottom of #44183 .
>@Chiiruno you should be able to use the current mesa just by deleting your cache. To be clear, that's:

>```
>sudo rm -rf /root/.cache/mesa_shader_cache
>rm -rf ~/.cache/mesa_shader_cache
>```
>The problem is, you may have to do it whenever you switch to a new version of mesa, even if you just want to go back from 18.1 to your previously working system config with 18.0. Fixing the cache logic would essentially clear the cache automatically when switching versions.

>For anyone hitting this problem, I'd suggest just deleting the cache and moving to 18.1. Hopefully by time there's another breaking update, we'll have a fix in place.

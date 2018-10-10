From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Wed, 10 Oct 2018 02:41:02 +0000
Message-ID: <48116.c428418619@nixpkgs.nixlore.dev>
In-Reply-To: <48116@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#issuecomment-428418619
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that most themes have all icons installed by only one package. On my system there are 71 themes installed. Only 3 of them have icons installed from more than one package.

If the main package of the theme provides a cache, presumably most of its icons will be available to applications without running a service. Only  additional icons offered by other packages will not be available. Therefore I think that it is good that the main theme package installs a cache (although it does not completely fixes the situation for packages installed with `nix-env`).

The service solution presented here keeps the cache when there is only one package contributing with icons to the theme. Otherwise it rebuilds the cache taking all the icons into account.

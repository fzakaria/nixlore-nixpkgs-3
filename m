From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nerdfonts: make it easier to configure and build
Date: Fri, 10 Apr 2020 00:32:19 +0000
Message-ID: <84858.rc406547216@nixpkgs.nixlore.dev>
In-Reply-To: <84858.rc406531189@nixpkgs.nixlore.dev>
References: <84858@nixpkgs.nixlore.dev> <84858.rc406531189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84858#discussion_r406547216
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts/create-shas.sh b/pkgs/data/fonts/nerdfonts/create-shas.sh
> @@ -0,0 +1,68 @@
> +#!/usr/bin/env bash
> +
> +# NOTE: Before running this script, please make sure this list is up-to-date -
> +# meaning there are no new fonts they provide
> +
> +nerdfonts_version="2.1.0"

@doronbehar Couldn't you just update the expression and then run the script?
That sounds like a sensible flow to me.

Though you'll have to pass the current nixpkgs checkout with `-f`, since this will use the nixpkgs of the system.

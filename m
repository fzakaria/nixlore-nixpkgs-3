From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts: provide opentype files for X11 bitmap fonts
Date: Tue, 25 Feb 2020 13:57:05 +0000
Message-ID: <75160.c590879169@nixpkgs.nixlore.dev>
In-Reply-To: <75160@nixpkgs.nixlore.dev>
References: <75160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75160#issuecomment-590879169
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be related to the thing you describe here, @rnhmjoj :

You should check whether the package contains both pcf/bdf and otb fonts with the *same* font-family name. If it does then Pango will still load the type 1 fonts and produce garbage.

> If yes, what is a workaround/fix for that? Breaking all old bitmap fonts is bad, breaking new ones though such a thing is worse.

The workaround is splitting the outputs of the package in `out` (for pcf, bdf...) and `otb` and only intall the `otb` output in your system.

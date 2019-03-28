From: "Cogitri" <Cogitri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging gxi in NixOS
Date: Thu, 28 Mar 2019 14:03:41 +0000
Message-ID: <58227.c477608408@nixpkgs.nixlore.dev>
In-Reply-To: <58227@nixpkgs.nixlore.dev>
References: <58227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58227#issuecomment-477608408
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. I've just allowed update-desktop-database to error out in the postinstall script, it not only fails on NixOS but also if one does unprivileged installs without setting DESTDIR (e.g. into $HOME) because it always tries to update /usr/{,local}/share/applications, instead warning if it doesn't work. I'll close this then, maybe gxi will be ready for packaging in NixOS in the future.

FWIW, Xi upstream is currently working on making Xi better usable as a library and to add a way to build plugins into editors as static lib. Plugins & Xi-core can't really be shared well across editors yet due to not having a stable API (and some plugins have to be built of the same git rev as Xi)

From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_attribute_=E2=80=98dfVersion=E2=80=99_missing_while_evaluat?= =?utf-8?q?ing_dwarf=5Ffortress?=
Date: Thu, 31 Mar 2016 15:01:43 +0000
Message-ID: <13985.c203977172@nixpkgs.nixlore.dev>
In-Reply-To: <13985@nixpkgs.nixlore.dev>
References: <13985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13985#issuecomment-203977172
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I got the origin of the error...

I have an override defining `theme` as `pkgs.xfce.gtk_xfce_engine` in my configuration.nix, and it is passed as argument to the derivation. That's the packages which doesn't have the dfVersion.

Sorry for the stupid bug :/

And thank's for the help :)

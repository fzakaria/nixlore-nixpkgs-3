From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash: cannot open help files
Date: Sat, 19 Sep 2020 13:38:50 +0000
Message-ID: <60361.c695214687@nixpkgs.nixlore.dev>
In-Reply-To: <60361@nixpkgs.nixlore.dev>
References: <60361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60361#issuecomment-695214687
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is more to it. Gnucash installs its document files into plain `/usr/share/doc` without `gnucash` subdirectory. Because of that common files like `AUTHORS` do have collisions with analogous files in other packages.

Edit: Ah, that's another issue. Which was resolved in 75fdc1c

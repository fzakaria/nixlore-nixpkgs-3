From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb produces .pc file with borked includedir=
Date: Mon, 19 Feb 2018 22:44:44 +0000
Message-ID: <35143.c366820227@nixpkgs.nixlore.dev>
In-Reply-To: <35143@nixpkgs.nixlore.dev>
References: <35143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35143#issuecomment-366820227
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the content of the entire `$(nix-build -A mariadb)/share/mysql/pkgconfig/mariadb.pc` file? Perhaps there's a line in the file which looks like `prefix=/nix/store/...`

I ask because the issue would be with `pkgconfig` not `mariadb`, which would affect a LOT of packages.

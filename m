From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb produces .pc file with borked includedir=
Date: Mon, 19 Feb 2018 23:03:39 +0000
Message-ID: <35143.c366822998@nixpkgs.nixlore.dev>
In-Reply-To: <35143@nixpkgs.nixlore.dev>
References: <35143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35143#issuecomment-366822998
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Running ```cat $(nix-build -A mariadb)/share/mysql/pkgconfig/mariadb.pc``` is so easy, I see the point in pasting that file here.)

Yes, there is ```prefix=/nix/store/...``` in there, as it should be. Nothing wrong with pkgconfig, it's the Nix mariadb package file that's causing trouble. The problem is that once ${prefix} gets expanded, you end up with a ```/nix/store/...-mariadb../nix/store/...``` path (double).

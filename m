From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-fresh: doesn't build on unstable
Date: Fri, 14 Jun 2019 07:35:12 +0000
Message-ID: <63110.c502002955@nixpkgs.nixlore.dev>
In-Reply-To: <63110@nixpkgs.nixlore.dev>
References: <63110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63110#issuecomment-502002955
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/94400462

Immediate problem: `#include <mysql.h>` — file not found

Probable cause: `mariadb` update moved `mysql.h` to `mysql/mysql.h`. I guess there are various standard ways to get this back into the include path…

Unsure why this doesn't affect the Still version.

But I am unlikely to rebuild LibreOffice today.

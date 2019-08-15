From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.15 -> 10.3.17
Date: Thu, 15 Aug 2019 13:25:03 +0000
Message-ID: <63355.c521639404@nixpkgs.nixlore.dev>
In-Reply-To: <63355@nixpkgs.nixlore.dev>
References: <63355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63355#issuecomment-521639404
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mariadb (and mysql) defines a set of install layouts: standalone, rpm, deb, svr4: https://github.com/MariaDB/server/blob/ae4b9b76/cmake/install_layout.cmake#L76 . We configure it as `standalone`, which is meant for read-writable single directory installations, but then override standalone defaults towards `deb`, which is closer to what we need in nixpkgs. deb installs libs in `lib` and plugins in `lib/mysql/plugin`: https://github.com/MariaDB/server/blob/ae4b9b76/cmake/install_layout.cmake#L177-L178 .

I suppose that it would be easier for us to switch the base layout to `deb`, but meanwhile its fine to tweak `standalone` to be more like `deb` and use `lib` and `lib/mysql/plugin`.

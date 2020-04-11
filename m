From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zoneminder: fix evaluation with new php refactor
Date: Sat, 11 Apr 2020 13:15:45 +0000
Message-ID: <84952.c612418980@nixpkgs.nixlore.dev>
In-Reply-To: <84952@nixpkgs.nixlore.dev>
References: <84952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84952#issuecomment-612418980
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for fixing zoneminder and for supplying the test!

The issue here is that the `pdo_mysql` driver doesn't know where the MySQL unix socket is located. I've opened #84993 to fix that. If you want a quick fix to continue testing before that's merged, you can set the socket location in the config with `services.zoneminder.database.host = "localhost:/run/mysqld/mysqld.sock"`.

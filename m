From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.22 -> 10.4.12
Date: Sat, 09 May 2020 15:36:35 +0000
Message-ID: <86900.c626193786@nixpkgs.nixlore.dev>
In-Reply-To: <86900@nixpkgs.nixlore.dev>
References: <86900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86900#issuecomment-626193786
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems `ha_tokudb.so` isn't part of the mysql output path:

> [ERROR] mysqld: Can't open shared library '/nix/store/al7j8gzl8qjhh6fdiwjdh7bqyrrm911r-mariadb-server-10.4.12/lib/mysql/plugin/ha_tokudb.so' (errno: 22, cannot open shared object file: No such file or directory)

However, this is already the case on master (aarch64 and i686).

We might want to figure out why it's not available on these arches, and possibly update the test to only test `tokudb` where it's available, but this can be done in a follow-up PR.

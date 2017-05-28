From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql service: change default data directory for 17.09
Date: Sun, 28 May 2017 12:46:28 +0000
Message-ID: <25931.c304511481@nixpkgs.nixlore.dev>
In-Reply-To: <25931@nixpkgs.nixlore.dev>
References: <25931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25931#issuecomment-304511481
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /var/lib is the default state directory on Linux, so there might be tools that expect this as the default. But I'm not aware of any.

Mysql itself expect that: https://github.com/NixOS/nixpkgs/issues/17998

Since the state directory apparently is built into mysql/mariadb (not just configured at runtime), I'd prefer nixos/nixpkgs to use the canonical locaion: ```/var/lib/mysql```

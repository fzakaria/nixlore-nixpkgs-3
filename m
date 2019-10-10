From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-client: create symlinks for libmariadb
Date: Thu, 10 Oct 2019 09:58:30 +0000
Message-ID: <70879.c540495398@nixpkgs.nixlore.dev>
In-Reply-To: <70879@nixpkgs.nixlore.dev>
References: <70879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70879#issuecomment-540495398
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think where we're at is:

1. `mariadb-client.dev` is unnecessarily broken by its `postInstall` script
2. ...but `mariadb-connector-c` still works, and it's what most people should be using anyway.

Still feels like we should fix `mariadb-connector-c` (`libmysql`), right? (And if so, I think your patch is simpler and better than mine.)

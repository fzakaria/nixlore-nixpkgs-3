From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql and mariadb are bloated, probably due to static linking
Date: Fri, 28 Jul 2017 10:22:41 +0000
Message-ID: <172.c318617470@nixpkgs.nixlore.dev>
In-Reply-To: <172@nixpkgs.nixlore.dev>
References: <172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172#issuecomment-318617470
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the mariadb-connector-c change coming up with the next mariadb bump, libmysqlclient is completely seperate at least (WIP on the openssl-1.1 branch).

The binaries sadly still are the same size, but should only be in a closure that actually needs the mariadb server..

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: change location configuration file to /etc/my.cnf
Date: Sat, 18 May 2019 10:07:13 +0000
Message-ID: <51314.c493665060@nixpkgs.nixlore.dev>
In-Reply-To: <51314@nixpkgs.nixlore.dev>
References: <51314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51314#issuecomment-493665060
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also saw the log messages recommending to setup a relay-log, so this might be a good idea.

Not so sure about the `rm ${cfg.dataDir}/mysql-bin-${toString cfg.replication.serverId}.*` part - why would we want to remove the binary log from servers or slaves during initial setup?

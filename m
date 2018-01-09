From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql.initialScript appears to be broken
Date: Tue, 09 Jan 2018 03:54:51 +0000
Message-ID: <5227.c356172877@nixpkgs.nixlore.dev>
In-Reply-To: <5227@nixpkgs.nixlore.dev>
References: <5227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5227#issuecomment-356172877
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an issue for me, but @lethalman's comment sorted it. If I disable `services.mysql`, then `sudo rm -r /var/db/mysql`, then re-enable `services.mysql`. It runs `initialScript` again.

Separately, I've discovered some issues with quoting. I think the SQL commands involving `initialDatabases` should surround `${database.name}` with backticks. I tried setting a `name` to e.g. `` "`some-db`" ``, but then the script tried to `! test -e "${cfg.dataDir}/${database.name}"`, which won't work with backticks..

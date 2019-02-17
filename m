From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sun, 17 Feb 2019 20:07:40 +0000
Message-ID: <55422.c464502481@nixpkgs.nixlore.dev>
In-Reply-To: <55422@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#issuecomment-464502481
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the service does not requires special permissions except the nvidia command, then you could:
* remove the user and sudo configuration
* make the service use a DynamicUser
* launch the nvidia command in `ExecStartPost` prefixed with a minus sign (see `man systemd.service`): the command will be executed as root.

This has the advantage of not needing an uid and slightly improving security.

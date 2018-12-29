From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Add restartTrigger for sshd_config
Date: Sat, 29 Dec 2018 19:06:45 +0000
Message-ID: <53050.c450513412@nixpkgs.nixlore.dev>
In-Reply-To: <53050@nixpkgs.nixlore.dev>
References: <53050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53050#issuecomment-450513412
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Care needs to be taken. `openssh` can't simply be restarted because some users might depend on its connection to access the machine itself. If the config has a single bug, `openssh` could fail to restart and lock users out. I'm not entirely sure myself how it all works currently (active connections stay alive or so), but this should be reviewed and tested with care.

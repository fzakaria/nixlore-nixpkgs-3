From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysqlBackup service: Grant privileges to backup user
Date: Mon, 25 Sep 2017 21:47:11 +0000
Message-ID: <29703.c332023472@nixpkgs.nixlore.dev>
In-Reply-To: <29703@nixpkgs.nixlore.dev>
References: <29703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29703#issuecomment-332023472
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested with systemd-timers, works for me! 👍 Thanks!

> I do not know why the -u option is required, but at least it won't harm anything.

Just tested it, seems like it isn't necessary anymore when the script is started by systemd instead of cron. But of course, won't harm anything. 🙃

> If I understand correctly, the privileges granted to the backup user will be added to what they already have.

Yes. I forgot there's also a `mysql` mysql user by default.

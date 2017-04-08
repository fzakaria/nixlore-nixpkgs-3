From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysqlBackup don't work with default settings
Date: Sat, 08 Apr 2017 17:45:13 +0000
Message-ID: <24728.c292734100@nixpkgs.nixlore.dev>
In-Reply-To: <24728@nixpkgs.nixlore.dev>
References: <24728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24728#issuecomment-292734100
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

timer have the following advantages:

- no extra daemon
- systemctl list-timer shows you when timer will be started the next time/when they were triggered
- you can easily inspect the log output and the exit status of the last run of the service using `systemctl status <service>`
- you do not have to care about what your command write to stdout/stderr, because systemd won't send you an email
- you can also trigger jobs manually for testing
- way more options how the service should be executed (ressource-control, permissions etc)
- for machines, which are not always on there is an option to run the service after boot if a run was missed.
- (the cronjob timespec is hard to remember)

I have also used fcron, which is a little bit more advanced in the past, but systemd timer are still better in all aspects IMHO.

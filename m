From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rsnapshot fails due to no permission to write /var/log/rsnapshot
Date: Wed, 11 Feb 2015 12:02:47 +0000
Message-ID: <6289.c73870859@nixpkgs.nixlore.dev>
In-Reply-To: <6289@nixpkgs.nixlore.dev>
References: <6289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6289#issuecomment-73870859
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that rsnapshot.pid should not go under /run, because it has no permission to write new files there. Rather, create a directory such as /run/rsnapshot like any other service, and change the permissions in systemd prestart like any other service.

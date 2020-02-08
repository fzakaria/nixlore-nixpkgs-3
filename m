From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab not working
Date: Sat, 08 Feb 2020 01:24:53 +0000
Message-ID: <56350.c583683267@nixpkgs.nixlore.dev>
In-Reply-To: <56350@nixpkgs.nixlore.dev>
References: <56350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56350#issuecomment-583683267
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Information about gitlab's startup progress is visible in `journalctl`:
```
$ journalctl | egrep -c 'gitlab|unicorn|workhorse|sidekiq'
135
```

I see six minutes pass between the initial `systemd: Started gitlab-workhorse.service.` and the final `unicorn: INFO -- : master process ready` that indicates gitlab is ready to respond to web requests. 
 (Upstream issue about slow startup: https://gitlab.com/gitlab-org/gitlab/issues/17721 )

Post the output from `journalctl | egrep 'gitlab|unicorn|workhorse|sidekiq` , which ought to have more information about what the trouble was?

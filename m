From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Tue, 14 Apr 2020 20:52:39 +0000
Message-ID: <85043.c613675570@nixpkgs.nixlore.dev>
In-Reply-To: <85043@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#issuecomment-613675570
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * I haven't done `cgi` testing yet but it is on my list. Being on my list isn't enough, though. `httpd` is so massive and so flexible two absolute requirements on my mind are: a good number of people other than myself need to test this, and we need to support running the master process as `root` because this change doesn't work with every possible scenario I can conceive. It **is** a good and sane default, though.

@aanderse 
Okay I missed some important information in my first message: I thought that httpd was running as root only during startup, but it turns out that the "master" thread is always root, only its child are unpriviledged. This explains many things, especially the fact that httpd is flexible enough to let a CGI script run as a different user than wwwrun.

Considering that, I would suggest to have an additional configuration parameter keepRoot and a slight addition in systemd configuration:
```
User = if cfg.keepRoot then "root" else cfg.user;
```

This way, it’s easy for someone who needs it (in the situation given above) to keep his setup in a working state after your change, and still allow people who don’t need privileged process at all to be safe in this side.

Does that seem like a good thing to you?

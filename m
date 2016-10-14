From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock service: init [wip]
Date: Fri, 14 Oct 2016 14:32:31 +0000
Message-ID: <19536.c253817074@nixpkgs.nixlore.dev>
In-Reply-To: <19536@nixpkgs.nixlore.dev>
References: <19536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19536#issuecomment-253817074
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imo this should be a user service. That should also relieve you from setting `$DISPLAY`:

```
systemctl --user show-environment | grep DISPLAY                                                      
DISPLAY=:0
```

I don't know too much about ordering and dependencies from user services to default targets, so it may or may not work. But I'm pretty sure that a system service that only locks a specific display can only work on single user systems.

Does `slock` work for you if you run it from a terminal? For me it complains: `cannot disable the out-of-memory killer for this process (make sure to suid or sgid slock)`. I have no setuid wrapper for slock..

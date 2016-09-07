From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service restarts after nixos-rebuild switch
Date: Wed, 07 Sep 2016 19:36:27 +0000
Message-ID: <18390.c245392260@nixpkgs.nixlore.dev>
In-Reply-To: <18390@nixpkgs.nixlore.dev>
References: <18390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18390#issuecomment-245392260
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I can't be sure other services haven't failed -- I've been AFK for all night, but all logs are clean.

@groxxda there is nothing strange before `Sep 07 11:00:00 Larry slim[1006]: pam_unix(slim:session): session closed for user rasen`, just a zillion of chrome audit messages.

whoa... that's strange

```
Jul 15 10:00:00 Larry slim[955]: pam_unix(slim:session): session closed for user rasen
...
Aug 18 11:00:00 Larry slim[1022]: pam_unix(slim:session): session closed for user rasen
...
Sep 07 11:00:00 Larry slim[1006]: pam_unix(slim:session): session closed for user rasen
```

I've done nixos-rebuild switches to mentioned commits back and forth, `systemctl status` reports no queued or failed jobs. (Though, I'm not sure display-manager is going to be restarted.)

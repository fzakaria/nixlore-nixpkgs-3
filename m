From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Sat, 27 Aug 2016 20:58:11 +0000
Message-ID: <18041.c242940455@nixpkgs.nixlore.dev>
In-Reply-To: <18041@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-242940455
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Service is up now

```
chris@renzo ~> systemctl status displaylink
● displaylink.service - DisplayLink Manager Service
   Loaded: loaded (/nix/store/09s6bxhim8d8hnwa7sd6xnfkcjmkqb70-unit-displaylink.service/displaylink.service; bad; vendor preset: enabled)
   Active: active (running) since Sat 2016-08-27 16:44:32 EDT; 2min 15s ago
 Main PID: 952 (.DisplayLinkMan)
   CGroup: /system.slice/displaylink.service
           └─952 /nix/store/4b8pl58v6619ns5il393ibiq7pf1gyls-displaylink-1.1.62/bin/DisplayLinkManager

Aug 27 16:44:32 renzo systemd[1]: Started DisplayLink Manager Service.
```

There's a lot of output from strace; anything in particular to grep for? Here's some:

`strace /nix/store/4b8pl58v6619ns5il393ibiq7pf1gyls-displaylink-1.1.62/bin/DisplayLinkManager 2>&1 | head -n 1000`

[gist](https://gist.github.com/chris-martin/45a2e945a5ba1b2a88f806ea8a872c0b)

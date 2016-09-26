From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow configuration of events{} block in nginx module
Date: Mon, 26 Sep 2016 06:09:17 +0000
Message-ID: <18961.c249486766@nixpkgs.nixlore.dev>
In-Reply-To: <18961@nixpkgs.nixlore.dev>
References: <18961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18961#issuecomment-249486766
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. I seem to have messed up when testing this out initially. 😐  Now after trying again, I get:

```
[emerg] 351#0: no "events" section in configuration
```

What do you think about adding a new option `services.nginx.eventsConfig` which defaults to `events{}` to take care of that? I can prepare a PR for that.

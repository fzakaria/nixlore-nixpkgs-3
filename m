From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logToJournal breaks when journald is stopped and started
Date: Fri, 30 Sep 2016 13:45:56 +0000
Message-ID: <16096.c250748119@nixpkgs.nixlore.dev>
In-Reply-To: <16096@nixpkgs.nixlore.dev>
References: <16096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16096#issuecomment-250748119
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm not sure why I had occasional failures even with restarts, but let's say that I just had a bad luck then. I propose:

```
systemd.services.systemd-journald.stopIfChanged = false;
```

and also, as a bonus:

```
systemd.services.systemd-journald.restartTriggers = [ config.environment.etc."systemd/journald.conf".source ];
```

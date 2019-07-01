From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WakeSystem systemd timer option not working
Date: Mon, 01 Jul 2019 12:40:49 +0000
Message-ID: <63937.c507247886@nixpkgs.nixlore.dev>
In-Reply-To: <63937@nixpkgs.nixlore.dev>
References: <63937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63937#issuecomment-507247886
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more precise, the service definition in `systemd.services` is as follows:

```
systemd.timers.wakeup = {
  wantedBy = [ "multi-user.target" ];
  timerConfig = {
      OnCalendar = [ "Mon 12:40:00"];
      WakeSystem = true;
    };
 };
systemd.services.wakeup = {
  script = "true";
};
```

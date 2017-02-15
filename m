From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd user timers will not start
Date: Wed, 15 Feb 2017 13:12:13 +0000
Message-ID: <22807.c280006911@nixpkgs.nixlore.dev>
In-Reply-To: <22807@nixpkgs.nixlore.dev>
References: <22807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22807#issuecomment-280006911
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's super odd - I have a whole bunch of user timers running here although they all use OnBootSec and OnBootInactiveSec instead of OnCalendar:

``` nix
systemd.user.timers."mbsync@" = {
  description = "Run mbsync every 5 minutes - %i";
  timerConfig = {
    OnBootSec = "10m";
    OnUnitInactiveSec = "5m";
    Unit = "mbsync@%i.service";
  };
};
```

Could you try that and see if you can get something running that way?

You do not need ```wantedBy = [ "default.target" ];``` from the service definition. Not sure if that causes problems (like it refuses to activate a unit that is run unconditionally or something like that).

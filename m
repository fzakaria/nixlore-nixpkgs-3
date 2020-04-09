From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Thu, 09 Apr 2020 12:44:18 +0000
Message-ID: <49415.c611507313@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-611507313
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something that would fix things for us would be to add a custom X-RestartOnReconfiguration option or something similar. That way we could ensure that any reverse dependency which triggers restarts of other services could always be stopped and started alongside the upgraded services to avoid triggering a premature restart.

I don't fully understand what you are saying here.  systemd services restart in isolation unless `PartOf=` is set. That is the restart of one service should never trigger the restart of another

What you're suggesting is also exactly how `restartIfChanged = true && stopIfChanged = false` is implemented.  theyr'e a property on the unit, that gets read during activation of the new configuration, and then decides based on that whether we should do `systemctl stop x.service && systemctl start x.service` which is prone to these race conditions reported here or does an atomic `systemctl restart x.service`


```
                    if (!boolIsTrue($unitInfo->{'X-StopIfChanged'} // "yes")) {
                        # This unit should be restarted instead of
                        # stopped and started.
                        $unitsToRestart{$unit} = 1;
                        recordUnit($restartListFile, $unit);
```

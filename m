From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Cosmic] Should disable RealtimeKit canary for GTK apps to launch
Date: Sun, 13 Dec 2026 11:09:38 +0000
Message-ID: <598309.c7671107531@nixpkgs.nixlore.dev>
In-Reply-To: <598309@nixpkgs.nixlore.dev>
References: <598309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598309#issuecomment-7671107531
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213110938.oS2c8kgwC8PFoPfSova92WDIw4hW3zzbRkZCTHAMpUM@z>

I found the issue and a workaround but it's not ideal.

The issue : 

```
$ sudo systemctl restart rtkit-daemon.service
busctl --system introspect org.freedesktop.RealtimeKit1 /org/freedesktop/RealtimeKit1

Failed to introspect object /org/freedesktop/RealtimeKit1 of service org.freedesktop.RealtimeKit1: Connection timed out

$ sudo journalctl -b -u rtkit-daemon.service --since "5 minutes ago" --no-pager

déc. 13 11:37:29 laptop systemd[1]: Stopping RealtimeKit Scheduling Policy Service...
déc. 13 11:37:29 laptop systemd[1]: rtkit-daemon.service: Deactivated successfully.
déc. 13 11:37:29 laptop systemd[1]: Stopped RealtimeKit Scheduling Policy Service.
déc. 13 11:37:29 laptop systemd[1]: Starting RealtimeKit Scheduling Policy Service...
déc. 13 11:37:29 laptop systemd[1]: Started RealtimeKit Scheduling Policy Service.
déc. 13 11:37:29 laptop rtkit-daemon[12005]: pthread_create failed: Resource temporarily unavailable
```

RealtimeKit is creating the timeout of xdg-desktop-portal-cosmic.

After some look around, here https://github.com/heftig/rtkit/issues/32 it talks about removing rtkit canary.

I added to my  desktop_environnement.ni file : 

`security.rtkit.args = [ "--no-canary" ];`

After rebuilding and rebooting, I test again and got a prompt answer:

```
busctl --system introspect org.freedesktop.RealtimeKit1 /org/freedesktop/RealtimeKit1
NAME                                TYPE      SIGNATURE RESULT/VALUE FLAGS
org.freedesktop.DBus.Introspectable interface -         -            -
.Introspect                         method    -         s            -
org.freedesktop.DBus.Properties     interface -         -            -
.Get                                method    ss        v            -
.GetAll                             method    s         a{sv}        -
org.freedesktop.RealtimeKit1        interface -         -            -
.Exit                               method    -         -            -
.MakeThreadHighPriority             method    ti        -            -
.MakeThreadHighPriorityWithPID      method    tti       -            -
.MakeThreadRealtime                 method    tu        -            -
.MakeThreadRealtimeWithPID          method    ttu       -            -
.ResetAll                           method    -         -            -
.ResetKnown                         method    -         -            -
.Resume                             method    -         -            -
.Suspend                            method    -         -            -
.MaxRealtimePriority                property  i         20           emits-change
.MinNiceLevel                       property  i         -15          emits-change
.RTTimeUSecMax                      property  x         200000       emits-change

```

That confirms the cause: RealtimeKit was failing to initialize its canary thread, which left its D-Bus interface unresponsive and caused xdg-desktop-portal to time out. With --no-canary, RealtimeKit responds normally, so the portal can start.

This workaround disables the canary, which is not good. I'll keep this workaround for now but hope  some rtkit/NixOS update will fixe my issue to remove this workaround.

From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Don't order systemd-user-sessions.service after network.target
Date: Wed, 08 May 2019 17:14:10 +0000
Message-ID: <61098.c490572104@nixpkgs.nixlore.dev>
In-Reply-To: <61098@nixpkgs.nixlore.dev>
References: <61098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61098#issuecomment-490572104
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Madness, all madness!

I gazed long into the bug, and the bug also gazed into me :)

> I apologize for any misunderstanding

That's quite alright, I'm just glad anyone is interested!

> wtf @ making everyone wait for network because other folks can't be bothered to use network-online.target if they need connectivity before running.  (is this an accurate summary of the situation?)

Re-reading #44524, I think this is pretty much it, actually.
I don't think the concern about IPv4/IPv6 is warranted, since with the current behaviour, services may be relying on `network.target`, which will already activate as soon as one of the two is ready. Nothing breaks here if we change to `network-online.target` in both cases.

> Not having network disappear out from user services.. seems like the right/appropriate behavior. Please don't casually change that? Is the alternative ordering "remove network interfaces, THEN try to stop user services"?? Because if that's correct that seems rather hostile and likely problematic.  At that point we might as well just make step one "cut power to the entire rack" and only afterwards signal user services... ;).

Haha! If I understand correctly (certainly this is how it's documented - see the manpage), `systemd-user-sessions.service` does not actually have anything much to do with sessions in the systemd sense, or with user services at all, but it merely needs to run to allow user logins.

This is why I referred to the upstream change as a hack - it only happens to work for SSH because disabling logins with PAM will forcibly close the inbound SSH sessions. Instead, systemd should have a principled way to terminate those sessions either 1) when `sshd.service` is stopped or 2) before `network-online.target` is unreached.

It's true, I think, that killing user logins will kill any services running under users who are not set to linger. However, `systemd-user-sessions.service` is ordered before the user's scope, and I am pretty sure that systemd must terminate the user's processes and services _before_ closing their scope!

```
$ systemctl list-dependencies systemd-user-sessions.service --before
systemd-user-sessions.service
● ├─getty@tty1.service
● ├─session-1.scope
● ├─systemd-ask-password-wall.service
● ├─user@1000.service
```

> I don't understand why "waiting for dhcpcd to fork" is somehow a significant delay

It waits to acquire a lease, so that depends how fast your DHCP server is ;) it may take several seconds even if nothing is wrong. By default, `dhcpcd` is more cautious than networkd. More importantly, if you have no network connection, then you must wait for `dhcpcd` to timeout!

> add a dependency on network-online,target from cloud-init?

I think this particular fix is already in place.

> Thanks for working on this, hopefully we can get this sorted soon. See also #60954 , I'm working on related issues as well.

Cheers mate, keep fighting the good fight!

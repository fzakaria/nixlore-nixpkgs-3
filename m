From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't support getting hostname from DHCP server
Date: Thu, 18 Jun 2020 15:28:45 +0000
Message-ID: <74847.c646097470@nixpkgs.nixlore.dev>
In-Reply-To: <74847@nixpkgs.nixlore.dev>
References: <74847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74847#issuecomment-646097470
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update after having a quick look at `src/hostname/hostnamed.c` (systemd): It would probably be best to allow `org.freedesktop.hostname1.set-hostname` and only deny `org.freedesktop.hostname1.set-static-hostname`. This would allow NetworkManager and other tools to change the transient hostname but the kernel hostname would only be updated if `/etc/hostname` isn't empty (i.e. `networking.hostName` should work as expected).

Additionally it might be nice if we could drop `0007-hostnamed-localed-timedated-disable-methods-that-cha.patch` entirely and replace it with custom Polkit rules (I think that should be possible, but I know very little about Polkit). If that works we could also change the rules dynamically based on `networking.hostName` and without having to recompile systemd (or anything else).

**Update**: Denying via Polkit should work as expected:
- https://manpages.debian.org/experimental/policykit-1/polkit.8.en.html#Authorization_Rules_Examples (contains an example for `org.freedesktop.hostname1.`)
- https://www.man7.org/linux/man-pages/man5/org.freedesktop.hostname1.5.html (interface description)

-> I think using Polkit instead of the patch is the way to go

From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avahi issues with 16.09
Date: Wed, 28 Sep 2016 14:00:06 +0000
Message-ID: <19034.c250174685@nixpkgs.nixlore.dev>
In-Reply-To: <19034@nixpkgs.nixlore.dev>
References: <19034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19034#issuecomment-250174685
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you only want mDNS, systemd-resolved may be an option for you..
But that avahi fails to claim the dbus name is strange. The avahi module adds the avahi pkg to dbus packages, so the policy file should be picked up.
Can you confirm that:
- dbus was reloaded/restarted after you enabled the avahi module
- there is an `<includedir>` entry for avahi in `/run/current-system/etc/dbus-1/system-local.conf`
- this directory contains `avahi-dbus.conf`
- `avahi-dbus.conf` allows the user `avahi` for `org.freedesktop.Avahi`:
```
  <policy user="avahi">
    <allow own="org.freedesktop.Avahi"/>
  </policy>
```
- `avahi-daemon` is running as user `avahi`

I don't get the dbus error you are seeing, but I didn't check with your specific commit.

Eventually our avahi module should be updated to behave more like the upstream service (for example socket activation, should also fix your permission error)...

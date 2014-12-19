From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Group `netdev` is missing when using Avahi
Date: Fri, 19 Dec 2014 20:33:53 +0000
Message-ID: <5404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5404
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a snippet from `/nix/store/…-system-path/etc/dbus-1/system.d/avahi-dbus.conf`:
```
  <!-- Allow everything, including access to SetHostName to users of the group "netdev" -->
  <policy group="netdev">
    <allow send_destination="org.freedesktop.Avahi"/>
    <allow receive_sender="org.freedesktop.Avahi"/>
  </policy>
```
`netdev` is one of those groups used by all the distros, just like `video` and `plugdev` (the latter one, actually, also doesn’t get created by NixOS and I’m not sure what implications this has).

I think this group should be created in `config/users-groups.nix`. Your thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5404

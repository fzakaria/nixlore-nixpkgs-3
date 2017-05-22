From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual recommends insecure configuration
Date: Mon, 22 May 2017 10:35:22 +0000
Message-ID: <25987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25987
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/nixpkgs/manual/#sec-steam-play recommends setting

```
services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTRS{idVendor}=="28de", MODE="0666"
    KERNEL=="uinput", MODE="0660", GROUP="users", OPTIONS+="static_node=uinput"
  '';
```

in order to use the steam controller. This is a bad idea, as it allows all users to inject arbitrary events, which could be used for privilege escalation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25987

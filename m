From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-resolved not working,no unit file installed
Date: Sat, 04 Apr 2020 00:48:52 +0000
Message-ID: <84201.c608924922@nixpkgs.nixlore.dev>
In-Reply-To: <84201@nixpkgs.nixlore.dev>
References: <84201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84201#issuecomment-608924922
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce, not even when checking out the exact same git commit hash and switching my system to it.

Looking at nixos/modules/system/boot/resolved.nix, as soon as it gets enabled, it does create the unit file - amongst other things, like creating a `/etc/systemd/resolved.conf` file.

```
● systemd-resolved.service - Network Name Resolution
   Loaded: loaded (/nix/store/xiq3lj3m6rgkigi6fkqiz28b88qakzcz-systemd-243.7/example/systemd/system/systemd-resolved.service; enabled; vendor preset: enable>
  Drop-In: /nix/store/6vb8pkpy4mbl6g3hk1g85qzm3iyx830j-system-units/systemd-resolved.service.d
           └─overrides.conf
   Active: active (running) since Sat 2020-04-04 02:44:52 CEST; 3min 38s ago
     Docs: man:systemd-resolved.service(8)
           https://www.freedesktop.org/wiki/Software/systemd/resolved
           https://www.freedesktop.org/wiki/Software/systemd/writing-network-configuration-managers
```

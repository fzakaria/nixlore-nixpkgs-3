From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution can't load settings/accounts
Date: Sat, 25 Mar 2017 19:18:46 +0000
Message-ID: <24333.c289233279@nixpkgs.nixlore.dev>
In-Reply-To: <24333@nixpkgs.nixlore.dev>
References: <24333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24333#issuecomment-289233279
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I previously fixed this by adding dconf as a dep, but apparently that doesn't suffice anymore. Having dconf in my user env directly, or in systemPackages, doesn't seem to help either.

I have
```
$ cat /nix/store/pbkwqpyg0wckpfzp6ssbbws8mdr68nph-dconf-0.26.0/share/dbus-1/services/ca.desrt.dconf.service 
[D-BUS Service]
Name=ca.desrt.dconf
Exec=/nix/store/c44fj6wks4bi8wxa62k1v0gmladqvy1s-dconf-0.26.0-lib/libexec/dconf-service
```

but I guess that path needs to be added somewhere...

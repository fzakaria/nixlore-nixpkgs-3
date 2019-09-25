From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dbus: snapper CLI fails because of failed dbus system-service discovery
Date: Wed, 25 Sep 2019 09:58:50 +0000
Message-ID: <69404.c534948174@nixpkgs.nixlore.dev>
In-Reply-To: <69404@nixpkgs.nixlore.dev>
References: <69404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69404#issuecomment-534948174
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm guessing the dbus service can't activate, which runs `snapperd`.
```
# DBus service activation config
[D-BUS Service]
Name=org.opensuse.Snapper
Exec=/nix/store/9s1g1kbxsvp7gx8wdz37dz5nq0vvdzsq-snapper-0.8.3/sbin/snapperd
User=root
```

Does running `snapperd` as root cause any exceptions etc. ?

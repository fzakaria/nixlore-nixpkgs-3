From: "OCharnyshevich" <OCharnyshevich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting profile picture in gnome-control-center no longer works
Date: Wed, 16 Feb 2022 08:12:33 +0000
Message-ID: <85357.c1041223506@nixpkgs.nixlore.dev>
In-Reply-To: <85357@nixpkgs.nixlore.dev>
References: <85357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85357#issuecomment-1041223506
X-GitHub-Login: OCharnyshevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Couapy ♥️
Works fine for me by just changing the settings:

`sudo systemctl edit accounts-daemon.service`

```
### Editing /etc/systemd/system/accounts-daemon.service.d/override.conf
### Anything between here and the comment below will become the new contents of the file

[Service]
PrivateTmp=false
```

`sudo systemctl restart accounts-daemon.service`

Ready to go

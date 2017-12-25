From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RDY] fcitx: fix keyboard not found
Date: Mon, 25 Dec 2017 14:15:18 +0000
Message-ID: <29558.c353872115@nixpkgs.nixlore.dev>
In-Reply-To: <29558@nixpkgs.nixlore.dev>
References: <29558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29558#issuecomment-353872115
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix the essential but I still have one problem, aka I can 't remove input methods (I can add them though). I believe this is due to this dbus problem:
`** (fcitx-config-gtk3:7035): WARNING **: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.fcitx.Fcitx-0 was not provided by any .service files`

There seems to be a dbus file in fcitx source that is unused in nixos:

```
cat src/module/dbus/org.fcitx.Fcitx.service.in
[D-BUS Service]
Name=org.fcitx.Fcitx
Exec=@bindir@/fcitx
```

How can I add this dbus service to the fcitx module ? hopefully it will solve the problem.

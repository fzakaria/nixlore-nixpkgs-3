From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth (bluez) + pulseaudio doesn't support hot swap audio
Date: Sat, 02 May 2020 08:50:34 +0000
Message-ID: <86441.c622896075@nixpkgs.nixlore.dev>
In-Reply-To: <86441@nixpkgs.nixlore.dev>
References: <86441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86441#issuecomment-622896075
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something interesting will come up in:

```
journalctl --user pulseaudio.service
```

Open in 1 terminal, while in another you:

1. `systemctl --user restart pulseaudio`
2. Connect to the bluetooth speaker and reproduce that state where you have to restart pulseaudio.

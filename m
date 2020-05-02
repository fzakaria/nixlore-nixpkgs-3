From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth (bluez) + pulseaudio doesn't support hot swap audio
Date: Sat, 02 May 2020 07:50:02 +0000
Message-ID: <86441.c622818662@nixpkgs.nixlore.dev>
In-Reply-To: <86441@nixpkgs.nixlore.dev>
References: <86441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86441#issuecomment-622818662
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think bluetooth with pulseaudio ever did this by default [1].

Thats the problem with expectations these days :laughing: 

So I suppose this bug is more of a feature request then. Judging from ArchLinux we need some `module-switch-on-connect` (and it may also need some addition help from Desktop environments like KDE)

BTW what is the standard way of then having to manually connect to a bluetooth device after you connect to it, should you be doing 

```
systemctl --user daemon-reload; systemctl --user restart pulseaudio
```

Or is there a better way to do it?

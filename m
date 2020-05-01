From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth (bluez) + pulseaudio doesn't support hot swap audio
Date: Fri, 01 May 2020 19:26:02 +0000
Message-ID: <86441.c622527959@nixpkgs.nixlore.dev>
In-Reply-To: <86441@nixpkgs.nixlore.dev>
References: <86441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86441#issuecomment-622527959
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually when connect to a bluetooth device I believe it does become a default sink, i.e. when I connected to my Anker Bluetooth Speakers it automatically picks the bluetooth audio, see screenshot
![Screenshot_20200501_212414](https://user-images.githubusercontent.com/2337269/80835034-4093dc80-8bf2-11ea-8298-0626b1f3252c.png)

Even after this happens, the audio still goes through my default laptop speakers though, I always have to run 

```
systemctl --user daemon-reload; systemctl --user restart pulseaudio
```

To get it to work

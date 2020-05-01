From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth (bluez) + pulseaudio doesn't support hot swap audio
Date: Fri, 01 May 2020 18:51:45 +0000
Message-ID: <86441.c622514907@nixpkgs.nixlore.dev>
In-Reply-To: <86441@nixpkgs.nixlore.dev>
References: <86441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86441#issuecomment-622514907
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdedetrich I have a somewhat similar setup but I don't have Bluetooth speakers to test this at the moment (I'm not at home). Regarding:

> In order to get the audio to play on the speakers. Sometimes you have to even manually restart the program.

VLC for example, IIRC has a drop down menu with it you can tell it to switch to use a different audio device. Did you happen to be looking for it?

What's a bit un-intuitive, is  this: Adding a Bluetooth device to your audio devices doesn't mean it will become a default sink and that what's called "sink-inputs" (programs that produce audio that serves as an input to sink (audio devices)) are gonna move themselves to the new sink.

A strong indicator that there's truly a bug would be:

```
pactl list sinks
```

showing nothing related to Bluetooth devices.

From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio realtime error with jackdbus integration
Date: Wed, 08 Jun 2016 15:30:23 +0000
Message-ID: <15851.c224626853@nixpkgs.nixlore.dev>
In-Reply-To: <15851@nixpkgs.nixlore.dev>
References: <15851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15851#issuecomment-224626853
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sometimes use jack and PA together to route PA to jack, however I don't use dbus. I use this command:

```
pulseaudio -k
sleep 1
pactl load-module module-jack-sink channels=2; pacmd set-default-sink jack_out
```

Seems I can use jack_control, even when PA uses the card:

```
~ $ jack_control start
--- start
~ $ pulseaudio -k
~ $ sleep 1
~ $ pactl load-module module-jack-sink channels=2; pacmd set-default-sink jack_out
```

But this if from a shell, at 7465bcd.

Does the log on your jackdbus service say anything?

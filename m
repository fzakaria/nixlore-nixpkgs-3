From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Fri, 31 Jan 2020 09:17:08 +0000
Message-ID: <77853.c580651846@nixpkgs.nixlore.dev>
In-Reply-To: <77853@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#issuecomment-580651846
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My spotifyd config is simply ``services.spotifyd.enable = true;`` My audio config is the following (using an external USB sound card):

```
  sound.enable = true;
  sound.extraConfig = ''
    defaults.pcm.card 1
    defaults.ctl.card 1
  '';
```

I recall that when I set this up I could not get audio output via the headphone jack working on my Raspberry Pi. Have you checked that your problem is specific to spotifyd? (For ALSA check with for example `speaker-test`.)

> I've tried again and I can't get either backends to work (using nixos-unstable, not this PR).

Why not try with this PR?

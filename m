From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ALSA sound mixing broken
Date: Thu, 04 Sep 2014 21:10:08 +0000
Message-ID: <3971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3971
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I `nixos-rebuild switch --upgrade` sometime yesterday and today I found out my `mpd` is unable to open audio device.

.asoundrc

```
pcm.dsp {
    type plug
    slave.pcm "dmix"
}
```

.mpdconf

```
audio_output {
  type "alsa"
  name "ALSA card"
  mixer_type "software"
}
```

I have to change `type "alsa"` to `type "oss"` to get any sound out of it but it does mean I don't get mixing anymore which I did previously.

I'm on nixos-unstable. I see some changes to `pulseaudio` which might be related?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3971

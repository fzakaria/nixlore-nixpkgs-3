From: "gadtfly" <gadtfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALSA restore udev rule not working
Date: Wed, 14 Jul 2021 20:42:05 +0000
Message-ID: <54387.c880194686@nixpkgs.nixlore.dev>
In-Reply-To: <54387@nixpkgs.nixlore.dev>
References: <54387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54387#issuecomment-880194686
X-GitHub-Login: gadtfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the workaround that I'm trying:

```
systemd.user.services.alsa-restore-fix = {
  after = [ "pulseaudio.service" ];
  wantedBy = [ "pulseaudio.service" ];
  script = "${pkgs.alsaUtils}/bin/amixer -c1 sset 'Speaker' 39";
};
```

I am not particularly familiar with writing systemd units so I have no idea if this is the "right" way to do this, but it seems to work.

I couldn't (sufficiently easily) figure out how to get a system-wide service to trigger on PulseAudio start (which happens per-user), so this is a user service.

I couldn't (sufficiently easily) figure out how to get `alsactl restore` (which requires root permissions) to work in a user service, so I'm just setting the volume directly.

`39` is 100% on this thing (the default it kept resetting to was `10`, which is 26%). The intention was always to manage the volume with PulseAudio.  This seems to work so far.

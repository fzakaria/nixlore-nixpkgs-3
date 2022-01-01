From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user-units can't be easily enabled/disabled per user
Date: Sat, 01 Jan 2022 11:52:38 +0000
Message-ID: <21460.c1003547083@nixpkgs.nixlore.dev>
In-Reply-To: <21460@nixpkgs.nixlore.dev>
References: <21460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21460#issuecomment-1003547083
X-GitHub-Login: petrosagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also just hit this problem. My usecase is that I have a set top box on which I want to run an application that plays audio (so it needs pulseaudio, which needs a non-root user). The end state should be a user systemd service that is only enabled for a specific user. I've tried numerous things and right now I settled for this very suboptimal solution:

```nix
  # TODO: do this declaratively
  system.activationScripts.multimedia.text = ''
    rm -rf /home/multimedia/.config/systemd
    mkdir -p /home/multimedia/.config/systemd/user/default.target.wants
    ln -s /etc/systemd/user/taped.service /home/multimedia/.config/systemd/user/default.target.wants/
    chown -R multimedia:multimedia /home/multimedia/.config/systemd
  '';
```

I'm running pipewire-pulse to provide the pulseaudio socket so `pulseaudio.systemWide` isn't an option (nor desirable).

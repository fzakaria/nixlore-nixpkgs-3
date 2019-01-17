From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disabling pulseaudio headphone mic boost
Date: Thu, 17 Jan 2019 10:53:40 +0000
Message-ID: <24184.c455129525@nixpkgs.nixlore.dev>
In-Reply-To: <24184@nixpkgs.nixlore.dev>
References: <24184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24184#issuecomment-455129525
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually using an acpid event now to fix the noise whenever headphones are plugged in:
```
  # Fix headphone white-noise on Dell XPS 13.
  services.acpid.enable = true;
  services.acpid.handlers.fixHeadphoneNoise = {
    event = "jack/headphone HEADPHONE plug";
    action = "${pkgs.alsaUtils}/bin/amixer -c0 sset 'Headphone Mic Boost' 10dB";
  };
```

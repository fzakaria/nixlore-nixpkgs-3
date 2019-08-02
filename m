From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: 1.0.96.181 -> 1.1.10.546
Date: Fri, 02 Aug 2019 19:13:22 +0000
Message-ID: <65602.c517814068@nixpkgs.nixlore.dev>
In-Reply-To: <65602@nixpkgs.nixlore.dev>
References: <65602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65602#issuecomment-517814068
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I agree this is enough to say Spotify on master is broken. 

Do you have any specific audio config?

Mine is:

```nix
  hardware.pulseaudio = {
    enable = true;
    package = pkgs.pulseaudioFull;
  };
```

Maybe try other audio devices like `APULSE_PLAYBACK_DEVICE = hw:0,0`?

For `dmix` works because apparently this is the output used when multiple programs emit sound. `hw:0,0` works too because it corresponds to my sound card (`aplay -l`)

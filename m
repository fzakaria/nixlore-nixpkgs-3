From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Wed, 17 Jul 2019 19:05:53 +0000
Message-ID: <37857.c512527769@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-512527769
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cx405 Yeah I have tried all that. Here is what I just tried:

I tried hplip and hplipWithPlugin from nixpkgs-unstable.
I tried the info from #17411 and [wiki](https://nixos.wiki/wiki/Scanners):
```
hardware = {
    sane = {
      enable = true;
      extraBackends = [ pkgs.unstable.hplipWithPlugin ];
      extraConfig."hpaio" = ''
      net 192.168.1.172
      '';
    };
  };
```
I tried `scanimage` with `sudo`:
```[~]-> sudo scanimage -L
device `v4l:/dev/video0' is a Noname Apple Facetime HD virtual device
```

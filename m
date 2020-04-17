From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-v4l2sink: init at unstable-20181012
Date: Fri, 17 Apr 2020 12:28:56 +0000
Message-ID: <84153.c615217160@nixpkgs.nixlore.dev>
In-Reply-To: <84153@nixpkgs.nixlore.dev>
References: <84153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84153#issuecomment-615217160
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I setup my system like this:

```nix
{
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    extraModulePackages = [
      (pkgs.linuxPackages_latest.v4l2loopback.overrideAttrs ({ ... }: {
        src = pkgs.fetchFromGitHub {
          owner = "umlaeute";
          repo = "v4l2loopback";
          # master 2020-04-17
          rev = "10b1c7e6bda4255fdfaa187ce2b3be13433416d2";
          sha256 = "0xsn4yzj7lwdg0n7q3rnqpz07i9i011k2pwn06hasd45313zf8j2";
        };
      }))
    ];
    extraModprobeConfig = ''
      options v4l2loopback exclusive_caps=1 video_nr=9 card_label="obs"
    '';
  };
}
```
I then rebooted to be sure I got all the latest, greatest kernely goodness and ran `sudo modprobe v4l2loopback exclusive_caps=1 video_nr=9 card_label="obs"`

Then, I merged this PR in to master locally, built this plugin and obs-studio:

```
nix-build . -A obs-v4l2sink -A obs-studio
```

and linked the plugin in to place:

```
ln -s $(realpath ./result)/share/obs/obs-plugins/v4l2sink/ ~/.config/obs-studio/plugins/v4l2sink
```

and then ran obs:

```
./result-2/bin/obs
```

and 

![image](https://user-images.githubusercontent.com/76716/79569310-61522300-8085-11ea-8ee4-5140d7af19df.png)

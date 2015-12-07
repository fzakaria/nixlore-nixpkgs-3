From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio muted every time the headphone jack is plugged in with the Mac Mini 7,1
Date: Mon, 07 Dec 2015 21:14:41 +0000
Message-ID: <11540.c162665541@nixpkgs.nixlore.dev>
In-Reply-To: <11540@nixpkgs.nixlore.dev>
References: <11540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11540#issuecomment-162665541
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add that my WiFi may need the following in the /etc/nixos/configuration.nix:

```
  networking.networkmanager.enable = lib.mkForce true;
  networking.wireless.enable = lib.mkForce false;
```

Disabling pulseaudio in the configuration:

```
  hardware = {
        pulseaudio.enable = false;
  };
```

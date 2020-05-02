From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth (bluez) + pulseaudio doesn't support hot swap audio
Date: Sat, 02 May 2020 07:58:11 +0000
Message-ID: <86441.c622828971@nixpkgs.nixlore.dev>
In-Reply-To: <86441@nixpkgs.nixlore.dev>
References: <86441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86441#issuecomment-622828971
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try:

```nix
    hardware.pulseaudio.extraConfig = ''
      load-module module-switch-on-connect
    '';
```

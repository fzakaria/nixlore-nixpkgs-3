From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype with pulseaudio has no sound
Date: Mon, 29 Jul 2013 09:07:28 +0000
Message-ID: <788.c21707426@nixpkgs.nixlore.dev>
In-Reply-To: <788@nixpkgs.nixlore.dev>
References: <788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/788#issuecomment-21707426
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I fixed this locally following the instructions in the forum posts above:

```
  hardware.pulseaudio.configFile = pkgs.runCommand "default.pa" {} ''
    sed 's/module-udev-detect$/module-udev-detect tsched=0/' \
      ${pkgs.pulseaudio}/etc/pulse/default.pa > $out
  '';
```

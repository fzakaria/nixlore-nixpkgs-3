From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: Optimal NixOS integration
Date: Fri, 15 Mar 2019 19:19:44 +0000
Message-ID: <57602.c473411239@nixpkgs.nixlore.dev>
In-Reply-To: <57602@nixpkgs.nixlore.dev>
References: <57602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57602#issuecomment-473411239
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> light / brightnessctl: backlight management

Could actkbd or acpid used instead? For brightness control locally I use
```
  brightness = pkgs.writeShellScriptBin "brightness.sh" ''
    bl_dev=`echo /sys/class/backlight/*`
    echo $(($(< $bl_dev/brightness) $1 $2)) >$bl_dev/brightness
  '';
  services.actkbd = {
    bindings = [
      { keys = [ 224 ]; events = [ "key" "rep" ]; command = "${brightness}/bin/brightness.sh - 10"; }
      { keys = [ 225 ]; events = [ "key" "rep" ]; command = "${brightness}/bin/brightness.sh + 10"; }
    ];
  };
```
Will this work for all videocards? If so, I would like to add brightness control defaults to actkbd, like we already have for sound control `sound.mediaKeys.enable = true;`

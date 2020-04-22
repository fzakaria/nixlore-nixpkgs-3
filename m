From: "pedrovelho" <pedrovelho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild causes sudo to be required to adjust screen brightness
Date: Wed, 22 Apr 2020 12:13:53 +0000
Message-ID: <14168.c617741986@nixpkgs.nixlore.dev>
In-Reply-To: <14168@nixpkgs.nixlore.dev>
References: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-617741986
X-GitHub-Login: pedrovelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all I get this problem on 20.03, the backlight worked on 19.09 and after `nixos-rebuild upgrade` it stopped working.
```sh
> sudo light -v 3 -A 10                                                                                                         
helpers.c:21: Error: could not open '/etc/light/targets/sysfs/backlight/auto/minimum' for reading
helpers.c:21: Error: Verify it exists with the right permissions
```
OR
```sh
> echo "200" | sudo tee /sys/class/backlight/intel_backlight/brightness
```
But in gnome it does not respond, and as you can see I need root access to change these files. It is strange that I also noticed my username not showing up on gdm, instead I have a username box. I wonder if this might be just a group missing for my user. Any thoughts? Is this related?
```sh
> uname -a                  
Linux fox 5.4.33 #1-NixOS SMP Fri Apr 17 08:50:26 UTC 2020 x86_64 GNU/Linux
> nix-env --version
nix-env (Nix) 2.3.4
> nixos-version 
20.03.1418.5272327b81e (Markhor)
> nix-instantiate --eval '<nixpkgs>' -A lib.version       
"20.03.1418.5272327b81e"
```
thanks in advance

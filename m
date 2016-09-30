From: "erlandsona" <erlandsona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to figure out lm-sensors
Date: Fri, 30 Sep 2016 23:00:47 +0000
Message-ID: <18991.c250871457@nixpkgs.nixlore.dev>
In-Reply-To: <18991@nixpkgs.nixlore.dev>
References: <18991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18991#issuecomment-250871457
X-GitHub-Login: erlandsona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor So I added `boot.kernelModules = [ "coretemp" "kvm-intel" ];` to my /etc/nixos/configuration.nix. Saved and ran `sudo nixos-rebuild switch`. 
Fans are still blowing at 80% and sensors is showing ~80ºF (~30ºC) temps for the cores...

My current configuration.nix can be found https://bitbucket.org/erlandsona/.dotfiles/src/2b73da3b961265539d997372f525bcde45984d5a/configuration.nix?at=master&fileviewer=file-view-default

It's only ~120 lines so I definitely feel like I'm missing something obvious...

Also network manager isn't working right? I'll add my hardware-configuration.nix to the repo as well...

Thank you all so much for your time helping me with this. I really want to use nix because the philosophically this os will save me loads of headache down the road. But it does feel a bit like learning Vim at the moment.

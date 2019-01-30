From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox developer edition package runs as "firefox"
Date: Wed, 30 Jan 2019 11:18:15 +0000
Message-ID: <30905.c458908104@nixpkgs.nixlore.dev>
In-Reply-To: <30905@nixpkgs.nixlore.dev>
References: <30905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30905#issuecomment-458908104
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce and found some unexpected behavior:
```
nix-env -i firefox-devedition-bin
which firefox
/run/current-system/sw/bin/firefox  (installed by system)
which firefox-devedition          
/home/bara/.nix-profile/bin/firefox-devedition
```
This is OK, but
```
nix-env -i firefox-devedition-bin-unwrapped
which firefox                              
/home/bara/.nix-profile/bin/firefox
realpath `which firefox`
/nix/store/4y5fvaw7j8kiybbgzv196n22l5xm8ral-firefox-devedition-bin-unwrapped-65.0b9/bin/firefox
nix-env -e firefox-devedition-bin-unwrapped
which firefox                    
/home/bara/.nix-profile/bin/firefox
realpath `which firefox`
/nix/store/4y5fvaw7j8kiybbgzv196n22l5xm8ral-firefox-devedition-bin-unwrapped-65.0b9/bin/firefox
nix-env -e firefox-devedition-bin 
which firefox           
/run/current-system/sw/bin/firefox
```
So after installing `firefox-devedition-bin-unwrapped` I had to remove both before the `firefox` symlink was gone.

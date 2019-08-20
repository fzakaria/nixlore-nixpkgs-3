From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VBoxClient --clipboard terminates silently
Date: Tue, 20 Aug 2019 17:04:41 +0000
Message-ID: <65542.c523106099@nixpkgs.nixlore.dev>
In-Reply-To: <65542@nixpkgs.nixlore.dev>
References: <65542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65542#issuecomment-523106099
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here. I noticed that I also have duplicate VBoxClient processes running with --display, --seamless, and --draganddrop. I think there's supposed to only be one of each...
```
> ps ax | grep VirtualBox
 1126 ?        S      0:00 /nix/store/7qx6mzcxz3rm1bn8wbgm353y40bl9wy6-VirtualBox-GuestAdditions-6.0.10-4.19.67/bin/VBoxClient --display
 1127 ?        S      0:00 /nix/store/7qx6mzcxz3rm1bn8wbgm353y40bl9wy6-VirtualBox-GuestAdditions-6.0.10-4.19.67/bin/VBoxClient --display
 1132 ?        S      0:00 /nix/store/7qx6mzcxz3rm1bn8wbgm353y40bl9wy6-VirtualBox-GuestAdditions-6.0.10-4.19.67/bin/VBoxClient --seamless
 1133 ?        Sl     0:00 /nix/store/7qx6mzcxz3rm1bn8wbgm353y40bl9wy6-VirtualBox-GuestAdditions-6.0.10-4.19.67/bin/VBoxClient --seamless
 1138 ?        S      0:00 /nix/store/7qx6mzcxz3rm1bn8wbgm353y40bl9wy6-VirtualBox-GuestAdditions-6.0.10-4.19.67/bin/VBoxClient --draganddrop
 1139 ?        Sl     0:01 /nix/store/7qx6mzcxz3rm1bn8wbgm353y40bl9wy6-VirtualBox-GuestAdditions-6.0.10-4.19.67/bin/VBoxClient --draganddrop
 2721 pts/2    S+     0:00 grep VirtualBox
```

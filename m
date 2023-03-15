From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE: "Lock screen" not working
Date: Wed, 15 Mar 2023 20:53:48 +0000
Message-ID: <38493.c1470826442@nixpkgs.nixlore.dev>
In-Reply-To: <38493@nixpkgs.nixlore.dev>
References: <38493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38493#issuecomment-1470826442
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to add to the comment above about the LockCommand and it someone stumbles upon this issue in the future, the xfce default locker is lightlocker. If you want to use that, then add the package in your nixos config and set the LockCommand to `light-locker-command -l` Btw @davidak, pantheon does have a lightlocker installed by default, could the same be done for xfce?

Thanks, i was having the same issue with XFCE+XMonad, which blocked my laptop from going to sleep when closing the lid with a "None of the screen lock tools ran successfully, the screen will not be locked" popup. Adding 
```
  environment.systemPackages = with pkgs; [
   ...
    lightlocker # Session-locker for XFCE workaround
  ];
```
to my NixOS config and adding light-locker into the XFCE settings worked perfectly.

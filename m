From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Unstable and 16.09 Release Channel Not Updating
Date: Wed, 14 Dec 2016 13:15:53 +0000
Message-ID: <21145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21145
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the past week or so, NixOS release-16.09 hasn't been updated by hydra due to issues with kernel builds.

Kernels have been timing out:

 - https://hydra.nixos.org/build/44741624
 - https://hydra.nixos.org/build/44741882
 - https://hydra.nixos.org/build/44769425
 - https://hydra.nixos.org/build/44769447
 - https://hydra.nixos.org/build/44769619
 - https://hydra.nixos.org/build/44769533

At one point, instability in the 4.8 build was also causing issues.

This is a bit dire now, because users on 16.09 using ACME / LetsEncrypt are now unable to update their certificates: https://github.com/NixOS/nixpkgs/issues/21144 making this a time-bomb as someone's certificate could be running out any moment now.

I'm not sure how to debug or investigate this, and would really like some help.

/cc @rbvermaa, @edolstra, @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21145

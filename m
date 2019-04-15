From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Mon, 15 Apr 2019 13:05:40 +0000
Message-ID: <58173.c483243264@nixpkgs.nixlore.dev>
In-Reply-To: <58173@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#issuecomment-483243264
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I've done a bit of investigation and I think the following is happening:
- I believe you are getting a permission denied as you don't have `services.udev.packages = [ brillo ];` in your `configuration.nix`. This should be set by the module but I don't know of a way to test modules without rebuilding my configuration off my local nixpkgs
- I looked at what was happening on mine and if I delete the file that doesn't exist on yours then It throws an error but works anyway
- I had set that file using `brillo -rc -S 1` but I had done this on 1.4.3 where it worked correctly
- I now have an error about failing to write to that file when running the same command
- If I manually do 'echo 1 >> backlight.intel_backlight.mincap` Then everything works correctly.
- The code throwing the error has changed from 1.4.3 to 1.4.4, Maybe this is an upstream bug?

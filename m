From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of "hello" fails on Raspberry Pi
Date: Tue, 17 Nov 2015 18:17:16 +0000
Message-ID: <11018.c157458001@nixpkgs.nixlore.dev>
In-Reply-To: <11018@nixpkgs.nixlore.dev>
References: <11018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11018#issuecomment-157458001
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank You for Your answer, but I'm new to the Nix package system and I do not know, what does the expression "full attribute path" mean. Could You please give a command line example that installs the "hello" by using the "full attribute path"?

Here's my current experience:

```
pi@raspberrypi ~/.nix-profile/channels/nixpkgs $ nice -n10 nix-env -iA pkgs.hello
error: attribute ‘pkgs’ in selection path ‘pkgs.hello’ not found
pi@raspberrypi ~/.nix-profile/channels/nixpkgs $ nice -n10 nix-env -iA nixpkgs.hello
error: ‘/nix/var/nix/profiles/per-user/pi’ is not a symlink
pi@raspberrypi ~/.nix-profile/channels/nixpkgs $ nice -n10 nix-env -iA nixpkgs.pkgs.applications.misc.hello
error: attribute ‘applications’ in selection path ‘nixpkgs.pkgs.applications.misc.hello’ not found
pi@raspberrypi ~/.nix-profile/channels/nixpkgs $ nice -n10 nix-env -iA nixpkgs.applications.misc.hello
error: attribute ‘applications’ in selection path ‘nixpkgs.applications.misc.hello’ not found
pi@raspberrypi ~/.nix-profile/channels/nixpkgs $ nice -n10 nix-env -iA applications.misc.hello
error: attribute ‘applications’ in selection path ‘applications.misc.hello’ not found
pi@raspberrypi ~/.nix-profile/channels/nixpkgs $
```

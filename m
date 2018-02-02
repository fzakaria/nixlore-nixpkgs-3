From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digitalbitbox: init at 2.2.2
Date: Fri, 02 Feb 2018 19:31:02 +0000
Message-ID: <33787.c362683169@nixpkgs.nixlore.dev>
In-Reply-To: <33787@nixpkgs.nixlore.dev>
References: <33787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787#issuecomment-362683169
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added separate commits, which I can squash once the review is positive :wink:. I'm trying to test this against the real hardware but am having issues with the udev rules. When one installs this package they get to add a `udev.packages` statement to their nixos-configuration in order to honor the udev rules for this package, however; since I'm building this package through `nix-build` I'm not sure how to get the udev rules applied to my system. Currently, the app is unable to see the device until I do and I want to perform a thorough test on my own machine so I'll have to test connecting to the device as well.

My first approach was to checkout this branch and attempt to `nix-rebuild test` against this branch. That way I can add `udev.packages` to my nixos-configuration and perhaps even add the package in my configuration for installation. The only problem with this is that my machine resorts to pulling all those builds from a month ago (I've upgraded and garbage collected since), which I can't sit through at the moment.

Another approach would be to rebase this entire branch on top of my current `nixos-version --revision` and then add the `udev.packages` rule to my configuration and `nixos-rebuild`-ing it against the rebased branch.

@Infinisil how would you go about this? Thanks for the assistance on this 🙇

From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release quality 17.09
Date: Sun, 12 Nov 2017 16:31:34 +0000
Message-ID: <31045.c343749156@nixpkgs.nixlore.dev>
In-Reply-To: <31045@nixpkgs.nixlore.dev>
References: <31045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31045#issuecomment-343749156
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat It's not that I don't want to provide information. The available logging information was limited. I got a "Warning" that a service didn't restart correctly, but running `nixos-rebuild switch` directly afterwards did succeed. I looked into `journalctl` and `journalctl -xe` and didn't see the details that were needed for a quick resolution.

I wouldn't mind running a Hydra instance for a limited number of packages, but not as long as I can't just copy paste something complete in my configuration.nix.

@fpletz The font issue mentioned is the most user visible problem and that's 100% open-source code. If there is an intention to make things better, one could setup a canary machine that compares pixels for various terminal emulators as well as e-mail programs for different versions for rendering 'the quick brown box...'. 

The reason this would be a reasonable approach is that desirable font changes for a given machine for the same configuration are extremely rare, while searching for "broken fonts" on a search engine returns many results. It is a recurring problem resulting from a lack of QA processes.

Implementing something like this could be done on various levels, but starting a terminal emulator, waiting for the window to exist with e.g. wmctr, making an automated screenshot (with scrot) and comparing the image to the reference image for equality seems to be in the realm of the possible (that could be a call to diff). Once that is in place, the same tests could be run on virtual graphics devices and shipped to end users even. End users could select that they want to opt in to the test program, where differences would result in an automatic rollback. That way they don't even need to report that their NVIDIA GTX1070 with sprinkles has a problem. Instead, they would just upgrade the next week, possibly automatically, and they would have never seen there was a problem in the first place. 

I agree that it would be better if Microsoft would maintain a Nix expression for Skype, but since they don't do that... If there was an open-source alternative for Skype, I wouldn't mind to share those with my contacts, but the last time I tried to use one, it didn't end well.

Regarding the legal issue: You should first establish that there is even a single EULA on this planet which says that you are not allowed to talk about the mere fact that a particular Nix expression accomplishes something when installed on your infrastructure. 

You can write a whole book about doing highly illegal things.

In fact, in the case of Nix it's a mathematical theorem: 

Given a complex state machine (a computer), and then executing a particular program will result in a particular bit being set to 1. There is no way that's illegal.

A less contrived argument is that it falls under interoperability laws and you are perfectly allowed to reverse-engineer even Oracle software for such work. 

I am fairly sure that Oracle would be happy to see its software work on NixOS out of the box with an integrated payment system so they can more easily take your money. It's just that NixOS is so incredibly insignificant right now that merely looking at this website won't have a positive ROI for them.

Doing much more than this, like running actual benchmarks and publishing those is against the EULAs of some companies, but that's a completely separate topic.

So, my point stands. Legally, your arguments are not sound. If you don't want to do work for free, that's an understandable position, but don't make up legal arguments based on nothing. 

Just because something is community driven, doesn't mean quality has to suffer. Comparing yourself to other distributions doesn't lead to a significantly better system. The reason NixOS exists, is because all the other distributions were designed badly. The other systems cannot and will never work.

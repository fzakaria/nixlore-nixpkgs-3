From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Tue, 04 Sep 2018 14:16:40 +0000
Message-ID: <45345.c418383591@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#issuecomment-418383591
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chances are lower, due to how backporting things work with NixOS. We usually don't backport features like those across versions. Then, there's also the need for *other* contributors to review the tests: I'm not sure this is a legit way to side-step the issue, but I think we need a new legit way to do that.

Your changes to installer-child.pl are probably 100% fine, and they test fine with all the installer.nix test. Let's see how the other members think the testing should be handled.

In the end, your `install-grub.pl` changes are pretty self-contained. It may be possible to make use of them only through modifying options in nixos' `configuration.nix`.

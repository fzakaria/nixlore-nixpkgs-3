From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres initdb doesn't work from command line on Nixos
Date: Sun, 24 Jun 2018 23:03:06 +0000
Message-ID: <23655.c399795367@nixpkgs.nixlore.dev>
In-Reply-To: <23655@nixpkgs.nixlore.dev>
References: <23655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23655#issuecomment-399795367
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nh2, Actually, with further investigation I find that this is due to the `environment.pathsToLink` setting being different on the two systems that I tested.

Workaround 1: `sudo -u postgres nix-shell -p postgresql --run 'initdb -D /tmp/testpostgres2`
Workaround 2: add `environment.pathsToLink = [ "/share" ];` to the nixos configuration.

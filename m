From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromecast doesn't work with NixOS firewall enabled
Date: Tue, 05 May 2020 16:34:49 +0000
Message-ID: <49630.c624162376@nixpkgs.nixlore.dev>
In-Reply-To: <49630@nixpkgs.nixlore.dev>
References: <49630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49630#issuecomment-624162376
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos we documented necessary firewall changes for VLC chromecast streaming in `nixos/doc/manual/release-notes/rl-1909.xml` - but in that case, it was a new feature, and adding it to the module system was a bit too much (there's no VLC module anyways)

I'm not sure if Chromecast ever worked in Chromium/Google Chrome on NixOS before. Did you check `nixos/modules/programs/chromium.nix` if your proposed change can be done without recompiling chromium, by writing to some of these files in `/etc` defined there?

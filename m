From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewer: GUI doesn't detect the running daemon
Date: Wed, 10 Jul 2024 07:52:10 +0000
Message-ID: <31421.c2219802076@nixpkgs.nixlore.dev>
In-Reply-To: <31421@nixpkgs.nixlore.dev>
References: <31421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31421#issuecomment-2219802076
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had this issue, too. I have (for whatever reason) installed `teamviewer` using `nix-env` and *at the same time* had also set up `services.teamviewer.enable = true;`. This worked fine until one of the two got updated. Then, I got the GUI (`nix-env`) to tell me that the daemon (`services.teamviewer`) doesn't run although it did. The solution here was to simply remove `teamviewer` from the `nix-env`. Then, both versions are in sync again (because `services.teamviewer` installs `teamviewer` anyways).

From: "Semantimancer" <Semantimancer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuration not kept after reboot
Date: Wed, 16 May 2018 20:46:31 +0000
Message-ID: <40533.c389659949@nixpkgs.nixlore.dev>
In-Reply-To: <40533@nixpkgs.nixlore.dev>
References: <40533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40533#issuecomment-389659949
X-GitHub-Login: Semantimancer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved the problem by booting into live disc, regenerating hardware-configuration.nix, and then (because I had seen hardware-configuration.nix get reset once already) manually copying everything into configuration.nix

Seems to be working, only side-effect is I can't import hardware-configuration.nix, so any future changes to the file will need to be migrated over manually

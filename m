From: "RobinRamael" <RobinRamael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Sat, 01 Jan 2022 23:48:04 +0000
Message-ID: <80936.c1003637291@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1003637291
X-GitHub-Login: RobinRamael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this issue when upgrading to NixOS 21.11. The cause for me was kitty (and others, like picom) being installed from home-manager. I had updated nixos, but not home-manager, causing kitty to look for the wrong driver (?). Went through all kinds of attempts to fix, but in the end simply rebuilding my home-manager config with the 21.11 channel did it. Maybe someone can learn from my mistakes if they find this :)

From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install intellij even though it's present in nixpkgs
Date: Sun, 09 Jul 2017 11:16:16 +0000
Message-ID: <27234.c313913760@nixpkgs.nixlore.dev>
In-Reply-To: <27234@nixpkgs.nixlore.dev>
References: <27234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27234#issuecomment-313913760
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make a difference if you try `nix-env -iA nixos.jetbrains.idea-community` or `nix-env -i idea-community`.
For the unfree packages like `clion` you would need to set `allowUnfree = true;` in your `~/.config/nixpkgs/config.nix`., or if you try installing them `nix-env` should throw an error message containing instructions.
If neither of those work then it would seem it could be something in your configuration. `NIX_PATH` seems OK on a first glance so I'm unsure at this point what could be causing that :-(.

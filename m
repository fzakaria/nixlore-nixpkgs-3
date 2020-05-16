From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: How to package the scripts in contrib/
Date: Sat, 16 May 2020 21:22:44 +0000
Message-ID: <87979.c629707368@nixpkgs.nixlore.dev>
In-Reply-To: <87979@nixpkgs.nixlore.dev>
References: <87979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87979#issuecomment-629707368
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe package them in a seperate `swaytools` set (is that the correct term), that has the advantage of both I think:

* Small closure
* Easy to discover: `nix search` on the name of the script instead of some abstract "swaytools" package
* Clear that it's only intended to be used with Sway
* Natural discovery of the rest of the scripts: `nix search grimshot` would give `nixos.swaytools.grimshot`, a natural second action would be `nix search swaytools` giving all the tools. We currently have a similar situation with other window managers; `nix search konsole`; `nix search kdeApplications` for example.

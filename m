From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nativeBuildInputs gives non native dependencies when used with overrides in all-packages.nix
Date: Tue, 27 Nov 2018 15:00:32 +0000
Message-ID: <49526.c442089255@nixpkgs.nixlore.dev>
In-Reply-To: <49526@nixpkgs.nixlore.dev>
References: <49526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49526#issuecomment-442089255
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we used `with pkgs.__splicedPackages;` in `all-packages.nix`... I suspect this might give a recursion error though? (not sure if nix is lazy enough for this) But in theory, it should be possible to write it in a way such that `python2` refers to the spliced package?

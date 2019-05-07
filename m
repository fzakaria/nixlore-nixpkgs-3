From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pazi: init
Date: Tue, 07 May 2019 04:58:45 +0000
Message-ID: <60324.c489908536@nixpkgs.nixlore.dev>
In-Reply-To: <60324@nixpkgs.nixlore.dev>
References: <60324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60324#issuecomment-489908536
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave up on site-functions and bash-completion since I think they are used to load "on demand" autocompletion stuff. While in this case the shell files are used to set an alias and other stuff.

I changed nixos/modules/programs/pazi.nix to include the generated shell scripts. I don't know if I should or could do it in the modules.

I put them in `${pkgs.pazi}/share/`. Not sure if it's ok.

I tested bash, zsh and fish and they seems to work fine.

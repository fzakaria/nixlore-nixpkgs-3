From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document pinning nixpkgs in manual
Date: Mon, 07 Aug 2017 09:55:09 +0000
Message-ID: <27994.c320621752@nixpkgs.nixlore.dev>
In-Reply-To: <27994@nixpkgs.nixlore.dev>
References: <27994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27994#issuecomment-320621752
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, and if it helps anyone, my source for setting `nix.nixPath` and managing it with git method, is: http://anderspapitto.com/posts/2015-11-01-nixos-with-local-nixpkgs-checkout.html

Except that has a typo on the line (the fourth `"`):

      nix.nixPath = [ "/etc/nixos" "nixos-config"=/etc/nixos/configuration.nix" ];

Should be something like the following instead:

      nix.nixPath = [ "nixpkgs=/etc/nixos" "nixos-config=/etc/nixos/configuration.nix" ];

And also I think it should be `git fetch --all` instead of just `git fetch` each time (so that all remotes are fetched).

From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: all-containers.service fails to start if no containers currently exist
Date: Tue, 19 Aug 2014 02:30:54 +0000
Message-ID: <3662.c52583143@nixpkgs.nixlore.dev>
In-Reply-To: <3662@nixpkgs.nixlore.dev>
References: <3662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3662#issuecomment-52583143
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm wait, AUTO_START looks like it should prevent this from happening.. I wonder what is going on?

EDIT : looks like the script doesn't get as far as AUTO_START, which is why it isn't catching this error. It errors out on line 327 in nixpkgs/nixos/modules/virtualisation/containers.nix because /etc/containers/*.conf doesn't match anything.

From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Fri, 05 May 2017 03:36:56 +0000
Message-ID: <24314.c299362719@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-299362719
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review @faho ! I'm embarrassed for not catching that earlier, but I'm glad you found it. :-)

FWIW: I've been running this version of the NixOS module for fish and the fish package on my two NixOS machines (my laptop on my multimedia machine) and it successfully initializes my omf config. Using fish as in `nix-shell --fish` works correctly (no clobbering), and the direnv and fzf fish hooks are loaded automatically (i can remove them from my config and they still work). (The fzf keybinds don't get assigned yet because those are implemented as a little oh-my-fish package and I haven't added oh-my-fish support yet, but the fzf_key_bindings function is made available according to its fish function path.)

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature] Implement programs.fish.enableCompletion
Date: Tue, 12 Nov 2019 10:45:11 +0000
Message-ID: <73264.c552839283@nixpkgs.nixlore.dev>
In-Reply-To: <73264@nixpkgs.nixlore.dev>
References: <73264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73264#issuecomment-552839283
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fish already has completions enabled by default. It is just that nobody created one for `nix-env`. There is [`fish_update_completions`](https://fishshell.com/docs/current/commands.html#fish_update_completions) tool that can generate completions files from manpages, which the module [runs](https://github.com/NixOS/nixpkgs/blob/6b0843d7e15699a7cd06dfc340c7c13779a19864/nixos/modules/programs/fish.nix#L202-L223) on `environment.systemPackages` but, obviously, it cannot figure out how to suggest attribute names.

From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs does not find my home directory on non-nixos (solution: install nscd)
Date: Thu, 31 Dec 2020 02:32:01 +0000
Message-ID: <12335.c752821224@nixpkgs.nixlore.dev>
In-Reply-To: <12335@nixpkgs.nixlore.dev>
References: <12335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12335#issuecomment-752821224
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is difficult to solve in Nix or Nixpkgs. It's a fundamental flaw in how glibc NSS lookups work - by dynamically loading plugins. The best solution is for the administrator of the machine to run nscd, which will be autodetected by any glibc version (even from Nix) and used to do NSS lookups via RPC to nscd, instead of dynamically loading plugins.

NixOS uses nscd in this way. IMO, that should be the policy of Nixpkgs: If you're using a non-NixOS distro, install nscd to solve this sort of user lookup issue.

Since that is a known solution, and since there isn't really any acceptable alternative (you could maybe figure out a way to modify Nixpkgs to include the sssd plugin in the glibc package, but that would require recompiling everything), I think this issue can be closed with nscd as the solution.

From: "JeffreyBenjaminBrown" <JeffreyBenjaminBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.org-roam: init at 0.1.2
Date: Mon, 08 Jun 2020 00:06:49 +0000
Message-ID: <80280.c640300462@nixpkgs.nixlore.dev>
In-Reply-To: <80280@nixpkgs.nixlore.dev>
References: <80280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80280#issuecomment-640300462
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried putting it under melpa instead of melpaStable. I even tried under elpa. They all give me the same error, except with a different line number.

It's as if Nix is looking at an old Melpa repo when it tries to build my config. Your config includes `company`, which I didn't know about and looks cool, so I tried adding that to my `melpaPackages` declarations and it installs fine. But company-roam and org-roam generate errors when I do likewise with them.

So I tried adding the overlay you mentioned. First time overlaying, and I don't know if I added it the right way. [How I added the overlay](https://github.com/JeffreyBenjaminBrown/nixos-experiments/commit/ab89f0ab43b97cc6ab0948bee2de55b1358ebbd0) didn't generate an error but neither did it solve this problem.

I tried to understand your .org file that turns into your .nix files. Oh my god, I haven't felt so stupid in years; I don't even know what I would have to study to understand it. When I run `org-babel-tangle` it actually deletes the three lines containing the word `roam` from the `.nix` files in your repo, but I tried studying those files after restoring them to their original state and can't make heads or tails of it.

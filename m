From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icepeak: init at 0.7.2
Date: Mon, 17 Feb 2020 00:18:52 +0000
Message-ID: <79155.c586773177@nixpkgs.nixlore.dev>
In-Reply-To: <79155@nixpkgs.nixlore.dev>
References: <79155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79155#issuecomment-586773177
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rkrzr You should be able to find `icepeak` on the haskell-updates branch:

https://github.com/NixOS/nixpkgs/pull/79819

The `haskell-updates` branch gets merged into `master` about once a week by peti.  However, it didn't happen last week because of some hydra breakage.  I imagine he'll probably do it in a week or so.

Until that happens, I'd recommend doing the following (although you don't necessarily have to do any of these):

- Rebase this PR on the `haskell-updates` branch.
- Use `haskell.lib.justStaticExecutables` on icepeak.  (You can grep through the code to see some examples of people doing this.)
- Add yourself to the maintainers section for icepeak.  You can do this by adding yourself to this list: https://github.com/NixOS/nixpkgs/blob/5af23cdaf6be13b6de2c5ffc9d9b8ef83a3578f7/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L2569

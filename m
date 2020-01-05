From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gi-gdkx11: Default to 3.X version
Date: Sun, 05 Jan 2020 12:25:56 +0000
Message-ID: <76883.c570907334@nixpkgs.nixlore.dev>
In-Reply-To: <76883@nixpkgs.nixlore.dev>
References: <76883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76883#issuecomment-570907334
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `default-package-overrides` section is generated semi-automatically and shouldn't be added to by hand.

Note that you *can* edit `default-package-overrides` by hand. The code that generates part of that section from Stackage looks for the comment "# LTS Haskell" and replaces everything that follows it until the end of the section: https://github.com/NixOS/cabal2nix/blob/master/update-stackage.sh#L46-L54.

In other words, if you add manual overrides before that comment, then it should be fine.

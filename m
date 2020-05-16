From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: expose the neovim-unwrapped manpage
Date: Sat, 16 May 2020 12:46:23 +0000
Message-ID: <87929.r413074169@nixpkgs.nixlore.dev>
In-Reply-To: <87929@nixpkgs.nixlore.dev>
References: <87929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87929#pullrequestreview-413074169
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This wrapper gets more and more complicated, I wonder why doesn't it use `symlinkJoin` as it would just grab everything there is in `neovim-unwrapped`. But that's out of scope for this PR. Could you move your addition a bit upwards? Before `optionalString (!stdenv.isDarwin)` so Darwin users will enjoy this enhancement it as well?

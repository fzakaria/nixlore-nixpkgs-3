From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add crypto options
Date: Sun, 10 Jun 2018 14:57:45 +0000
Message-ID: <41798.c396055626@nixpkgs.nixlore.dev>
In-Reply-To: <41798@nixpkgs.nixlore.dev>
References: <41798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41798#issuecomment-396055626
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on crypto options (since ssh is about crypto), I would even go as far as to turn all the crypto stuff we hardcode now into options.

:-1: on everything else (bloat, `man ssh` has a ton more useful options, should we add them too?).
While I agree that those `TCPKeepAlive` and etc options are nice, if I were you I would add them and maybe others as examples to `extraConfig` option instead.

Also, I feel like the usual convention on defaults with values that are not to be overridden by nix is to set them to `null`s not to valid values of the target type like `[]` and `3`.

Also, links between options should use "<option>" tag, not "see below". Options can be sorted pretty arbitrarily in the manual.

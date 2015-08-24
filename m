From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Mon, 24 Aug 2015 12:27:26 +0000
Message-ID: <9073.c134171730@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-134171730
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I did not describe the algorithm correctly, yes.
The typical workflow would be:
1. Hack dotfiles around till they work as expected
2. Run system update (or some diff-like util) to see the diff
3. Update the generator with that diff
4. Run system update to check that you applied it correctly (no warnings)

The point is that if you made correct changes to the dotfiles generator so that it would generate exactly the dotfiles you already have in your home, it would assume you have already made the updates and it's just the `.nix-dotfiles` that needs updating.

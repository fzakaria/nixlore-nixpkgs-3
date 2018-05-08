From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
Date: Tue, 08 May 2018 11:47:12 +0000
Message-ID: <40165.c387376302@nixpkgs.nixlore.dev>
In-Reply-To: <40165@nixpkgs.nixlore.dev>
References: <40165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40165#issuecomment-387376302
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be caused by 8ab8d9cb74e75de46e647a5d77c137f7ef3ebd2b. We shouldn't have variable references in `nix.nixPath` because they don't get expanded in all contexts. (Indeed it's not clear whether that's desirable at all.) Ping @grahamc.

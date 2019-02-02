From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Sat, 02 Feb 2019 12:39:36 +0000
Message-ID: <54585.c459962063@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-459962063
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue is probably that `vim-plugin-nix` has some dependencies that aren't declared in its nix derivation? And then vam just goes looking for it on its own?

It would be nice to have a way to tell vam not to do that. Instead it should hard-fail, giving an error message that a dependency couldn't be satisfied.

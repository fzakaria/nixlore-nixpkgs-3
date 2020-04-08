From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could the default hash value of `fetchGit` be something of the correct length?
Date: Wed, 08 Apr 2020 11:43:37 +0000
Message-ID: <84625.c610910202@nixpkgs.nixlore.dev>
In-Reply-To: <84625@nixpkgs.nixlore.dev>
References: <84625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84625#issuecomment-610910202
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fear the current error message when not providing a hash is coming from nix itself, and I don't think adding an intermediate layer into nixpkgs for everything using fixed-output derivations is desirable. I propose opening an issue to nix itself. Also note there have been some changes recently, and hashes are moving to [SRI hashes](https://www.w3.org/TR/SRI/). `fetchgit` is still hardcoded to `sha256` for now, but this might change - have a look at `fetchurl` for example.

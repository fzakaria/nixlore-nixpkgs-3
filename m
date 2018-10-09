From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipenv fails to create virtualenv outside of `nix-shell`
Date: Tue, 09 Oct 2018 13:03:08 +0000
Message-ID: <48107.c428183157@nixpkgs.nixlore.dev>
In-Reply-To: <48107@nixpkgs.nixlore.dev>
References: <48107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48107#issuecomment-428183157
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the culprit is that `$PYTHONPATH` is set by `nix-shell`, but not the others. Copying the contents of that env variable makes it work in both `nix run` and the user profile.

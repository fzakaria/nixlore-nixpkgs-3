From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubyPackages: update
Date: Mon, 30 Dec 2019 16:50:18 +0000
Message-ID: <76595.c569731607@nixpkgs.nixlore.dev>
In-Reply-To: <76595@nixpkgs.nixlore.dev>
References: <76595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76595#issuecomment-569731607
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For that we need some infrastructure from rubygems.

1. Extend the gem spec schema to contain a set of name/URL/sha256 tuples that will be downloaded as part of the installation.
2. Extend rubygems to handle the download and put them in a pre-determined location.
3. Make a big PR campaign to convert existing gems to use that mechanism instead of doing custom downloads.
4. (bonus) Extend the bundle.lock format to also contain that information.

With that in place we will be able to take over the download part with nix.

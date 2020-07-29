From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Wed, 29 Jul 2020 13:19:50 +0000
Message-ID: <75584.r455757379@nixpkgs.nixlore.dev>
In-Reply-To: <75584@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#pullrequestreview-455757379
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It should be noted in the docs that some of these functions may write to the store, which is not safe when Nix is handling secrets. This is in contrast to `builtins.toJSON` etc, which operate entirely in memory.

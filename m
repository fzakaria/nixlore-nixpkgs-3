From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: json-glib-1.2.0 not installing on Darwin
Date: Tue, 12 Jul 2016 20:56:10 +0000
Message-ID: <16615.c232178508@nixpkgs.nixlore.dev>
In-Reply-To: <16615@nixpkgs.nixlore.dev>
References: <16615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16615#issuecomment-232178508
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice that the store paths are the same, so you're not using the version in the nixpkgs checkout but the one picked up from `~/.nix-defexpr` in both instances.  When using `nix-env` you probably want to use `-f` not `NIX_PATH`.

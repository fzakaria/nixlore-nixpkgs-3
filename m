From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Tue, 01 Jan 2019 23:25:32 +0000
Message-ID: <53111.c450765016@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-450765016
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you explicitly add `glib.dev` to `configuration.nix`? It will probably not be installed unless you ask for it (before https://github.com/NixOS/nixpkgs/pull/38486).

Nix only adds to `PATH` the packages you mention in `environment.systemPackages` (or, more precisely, install to a profile used by the user). And of the packages, if they have multiple inputs, only certain inputs are installed by default.

Nix never adds transitive dependencies to a profile in order to allow applications depend on conflicting packages – this has a downside, the app needs to be able to find the dependency in the Nix store instead a global path like Nix profile or `/usr`; one example of that is the need to manually patch the desktop files to use full Nix store path to gapplication.

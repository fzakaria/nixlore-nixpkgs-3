From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] A simple ADC downloader for upcoming darwin goodness
Date: Sun, 05 Oct 2014 03:44:34 +0000
Message-ID: <4327.c57925690@nixpkgs.nixlore.dev>
In-Reply-To: <4327@nixpkgs.nixlore.dev>
References: <4327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4327#issuecomment-57925690
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative approach would be to expect that the user has the downloadable file already in the store via `requireFile`, like so: https://github.com/NixOS/nixpkgs/blob/40f7b0f9df5a35d56d4f44fc02067f49d104a191/pkgs/games/gsb/default.nix#L17-21

However, I do like that `fetchadc` will automatically fetch the file if given an ADC user/password - especially when you consider the [difficulty of manually adding large large files into the nix store](https://nixos.org/wiki/How_to_add_files_to_the_nix-store#Large_files).

Regardless,  the user need not specify the ADC user/password if they manually put the file in their store, in which case nothing is really lost by having something like `fetchadc`, so I think the `fetchadc` approach is better than just resorting to something like `requireFile`.

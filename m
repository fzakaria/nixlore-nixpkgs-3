From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -qa shows unfree software
Date: Tue, 17 Dec 2019 20:27:47 +0000
Message-ID: <74622.c566735434@nixpkgs.nixlore.dev>
In-Reply-To: <74622@nixpkgs.nixlore.dev>
References: <74622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74622#issuecomment-566735434
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have a good way to control what shows up in `nix-env`. The two options are:

1. Assert on evaluation of "name" causing nix-env to silently hide them but also causing issues like https://github.com/NixOS/nixpkgs/issues/38952.
2. Assert on "drvPath" & "outPath" as done after ae16dd1 and before 50148f06304ba1dce9130f9476a73fc2d955e10e, causing `nix-env -q` to show even unfree and broken derivations.

I would prefer this to be resolved in Nix by checking something like `meta.available` and hiding for `nix-env -q` but not `nix-env -i`. But until we get that we have choose between these two bad behaviors.

See also https://github.com/NixOS/nix/issues/1963

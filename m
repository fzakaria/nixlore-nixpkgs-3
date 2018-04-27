From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: in nix-shell, 'pipenv install' etc. fail with "ModuleNotFoundError: No module named 'pip._internal'"
Date: Fri, 27 Apr 2018 12:35:54 +0000
Message-ID: <39558.c384957150@nixpkgs.nixlore.dev>
In-Reply-To: <39558@nixpkgs.nixlore.dev>
References: <39558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39558#issuecomment-384957150
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've experimented some more, and it seems like the error **only occurs when using nix-shell** (whether with `--run` or interactively, whether with `-p pipenv` or with a `default.nix` doesn't seem to matter), but not when having `pipenv` installed by listing it in `/etc/nixos/configuration.nix` or by imperatively in the current user's profile with `nix-env -iA nixos.pipenv`.

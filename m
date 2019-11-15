From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: seq imported from ELPA while already provided by Emacs
Date: Fri, 15 Nov 2019 12:20:24 +0000
Message-ID: <73346.c554339046@nixpkgs.nixlore.dev>
In-Reply-To: <73346@nixpkgs.nixlore.dev>
References: <73346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73346#issuecomment-554339046
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`elpa-packages.nix` already contains a few things mapping builtins that used to be separate packages to `null`.
This ensures that anything depending on `seq` will get the correct dependency graph while actually using the emacs builtins.

The correct fix here is to map `seq` to `null`, maybe with a conditional checking the emacs version.

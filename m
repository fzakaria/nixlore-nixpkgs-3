From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telega-server: init at 0.4.0
Date: Mon, 12 Aug 2019 23:20:05 +0000
Message-ID: <64977.c520629855@nixpkgs.nixlore.dev>
In-Reply-To: <64977@nixpkgs.nixlore.dev>
References: <64977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64977#issuecomment-520629855
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have `telega` packaged in Nixpkgs (along with the rest of Melpa) in the `emacsPackagesNg` package set.

You're better of building the server as a part of `emacsPackagesNg.telega` by adding an override in https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs-modes/melpa-packages.nix#L38 as if I understand things correctly the server doesn't make sense without the emacs bits and vice versa.

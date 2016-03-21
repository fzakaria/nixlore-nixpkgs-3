From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to use lib.optional keys with configuration.nix
Date: Mon, 21 Mar 2016 04:23:26 +0000
Message-ID: <14097.c199116902@nixpkgs.nixlore.dev>
In-Reply-To: <14097@nixpkgs.nixlore.dev>
References: <14097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14097#issuecomment-199116902
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, your assumptions are correct. Unfortunately the current state is that hydra builds only the versions referred from `pkgs/top-level/all-packages.nix`. If you need a special version you will have to compile it yourself right now and if a single flag or combinations of flags introduce a build failure we probably are not testing for it right now. There are some packages that do have multiple versions (like minimal or full) defined, but most don't.

We should do something about that, but I'm not sure how. We don't have the resources to build all combinations of flags over the whole package set.

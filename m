From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Mon, 16 Mar 2020 23:01:52 +0000
Message-ID: <82051.c599796030@nixpkgs.nixlore.dev>
In-Reply-To: <82051@nixpkgs.nixlore.dev>
References: <82051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82051#issuecomment-599796030
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need reviews on two things:

First, validate that for each URL, the string between `stdenv-linux/` and `/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778` matches the name of the `.nix` file it is contained. Example: `stdenv-linux/armv5tel/0eb0ddc4dbe3cd5415c6b6e657538eb809fc3778` is in `armv5tel.nix`.

Second, clone the repo and: `nix-build pkgs/stdenv/linux/bootstrap-files/armv{5tel,6l,7l}.nix` then `nix-build pkgs/stdenv/linux/bootstrap-files/armv{5tel,6l,7l}.nix --check`

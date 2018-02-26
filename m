From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run doesn't set PYTHONPATH
Date: Mon, 26 Feb 2018 07:03:40 +0000
Message-ID: <35627.c368408482@nixpkgs.nixlore.dev>
In-Reply-To: <35627@nixpkgs.nixlore.dev>
References: <35627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35627#issuecomment-368408482
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix-shell properly sets PYTHONPATH but nix run does not. I'm sure this is a misunderstanding but it seems to be a regression in the new nix run.

The purpose of `nix-shell` and `nix run` is different. The former is used for development purposes and therefore runs a setup hook which sets up `PYTHONPATH`. The latter is solely for running applications and therefore does not.

> nix-shell -p python3 python3.pkgs.numpy

This usage of `nix-shell` is incorrect. While it typically worked because `PYTHONPATH` was set up, this is not the supported way of working. Instead, use 

> nix-shell -p 'python3.withPackages(ps: with ps; [ numpy ])'

Unfortunately `nix run` does not (yet) support the above way of creating a derivation.

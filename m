From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix neovim PYTHONPATH handling
Date: Thu, 12 Jul 2018 05:15:49 +0000
Message-ID: <43388.c404391817@nixpkgs.nixlore.dev>
In-Reply-To: <43388@nixpkgs.nixlore.dev>
References: <43388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43388#issuecomment-404391817
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This wiping is necessary for the python providers, though, otherwise a
python2 nix-shell will make the python3 provider read python2 files.

Why set `PYTHONPATH` to begin with? I mean, isn't it expected behaviour that `PYTHONPATH` can break things. How about using `nix-shell -p "python.withPackages(ps: with ps; numpy)"` which is the recommended solution? Would the issue then still exist?

I think overall it is a good change, and I don't object to it.

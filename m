From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccemacs packaging
Date: Sat, 09 May 2020 20:43:32 +0000
Message-ID: <87400.c626232869@nixpkgs.nixlore.dev>
In-Reply-To: <87400@nixpkgs.nixlore.dev>
References: <87400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87400#issuecomment-626232869
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two things I can think of that might be different from other distros:

- I have tons of ELPA packages in my config (125 from /elpa/ in `load-path` + builtin paths), which get doubled when we add eln-* suffix to each one.
- NixOS disables ld.so.cache: https://github.com/NixOS/nixpkgs/blob/3155fbff0adcd8abf762a5689de4af1c7b93b974/pkgs/development/libraries/glibc/common.nix#L62

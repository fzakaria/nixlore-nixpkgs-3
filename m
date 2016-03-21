From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl doesn't work in nix-shell because of $SSL_CERT_FILE=/no-cert-file.crt default
Date: Mon, 21 Mar 2016 17:10:48 +0000
Message-ID: <13744.c199384441@nixpkgs.nixlore.dev>
In-Reply-To: <13744@nixpkgs.nixlore.dev>
References: <13744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13744#issuecomment-199384441
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest the following:
- Add environment variable `$IN_PURE_NIX_SHELL` in nix-shell which is set when we're calling `nix-shell --pure` (in addition to $IN_NIX_SHELL)
- change the condition in https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L387 to (modulo my mistakes of bash syntax)
  
   if [ -z "$SSL_CERT_FILE"  -a ( -z $IN_NIX_SHELL -o -n $IN_PURE_NIX_SHELL ) ]; then  

This way we get the desired behavior in `nix-shell` while still being as pure as in a normal build when using `nix-shell --pure` (which is to be expected when using `--pure`).
Also, in the meantime, when people still use versions of `nix` that don't have `$IN_PURE_NIX_SHELL` yet, `nix-shell --pure` wouldn't be as pure as it could be, but this bug would be fixed (which is more important IMHO).

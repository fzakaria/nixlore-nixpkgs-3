From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New packages: claws-mail-3.10.1, libetpan-1.5.
Date: Sun, 05 Oct 2014 16:30:17 +0000
Message-ID: <4381.c57943146@nixpkgs.nixlore.dev>
In-Reply-To: <4381@nixpkgs.nixlore.dev>
References: <4381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4381#issuecomment-57943146
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robberer: In configuration.nix's environment.systemPackages you would
use

  [ ... (clawsMail.override { enablePgp = true; }) ... ]

for the instance in the system environment or use
nixpkgs.config.packageOverrides as described in the NixOS manual to
set the flag for all uses of the package.  Have you tried this in
~/.nixpkgs/config.nix:

  {
    packageOverrides = pkgs: {
      clawsMail = (pkgs.clawsMail.override { enablePgp = true; })
    };
  }

as suggested here?
https://nixos.org/wiki/Howto_develop_software_on_nixos

...I actually haven't found the documentation for config.nix yet :).
Using packageOverrides in ~/.nixpkgs/config.nix works for me but your
syntax doesn't.

@fpletz: And thanks, cool to hear there's interest.  This actually
stopped me from giving NixOS a proper try a while back.

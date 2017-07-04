From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider changing `nixpkgs-overlays` to a list of paths
Date: Tue, 04 Jul 2017 22:38:40 +0000
Message-ID: <27065.c312963072@nixpkgs.nixlore.dev>
In-Reply-To: <27065@nixpkgs.nixlore.dev>
References: <27065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27065#issuecomment-312963072
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, putting the right .nix files into the overlays directory would probably work.
I do however feel that from a UX point of view the approach of manually curating some files in a config directory feels a little confusing. There was some talk about a *tool-based* approach to manage those files (Think `nix-channel --add`; or like the popular conda package manager `conda config --add channels conda-forge `). Those tools would however need to be written.

I was overjoyed when I found out the other day that one could have this *private channel behaviour* by simply specifying in your NixOS `configuration.nix`
```
nix.nixPath = [ "nixpkgs=https://nixos.org/channels/nixos-17.03/nixexprs.tar.xz" "nixpkgs-overlays=https://github.com/knedlsepp/nixpkgs-overlays/archive/master.tar.gz" ];
```
(or the equivalent `$NIX_PATH` on a regular distro).
It turned out however that this does not scale beyond a single overlay easily, which I think is disappointing. This brought me to think a little about the `NIX_PATH` and it seemed really absurd to me the way that `nixpkgs-overlays` is represented there. It just feels like a natural fit to want overlay*s* to be an easily extensible list. That's probably the same reason why the initial design used the variable `$NIXPKGS_OVERLAYS`.
I think overlays are a great concept and should become the standard way of providing stuff on top of nixpkgs as [other solutions](https://github.com/knedlsepp/pkgs-on-nixpkgs) even though they work are simply more ad-hoc and don't integrate as well as overlays.

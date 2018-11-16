From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops broken in master
Date: Fri, 16 Nov 2018 01:59:56 +0000
Message-ID: <50419.c439255902@nixpkgs.nixlore.dev>
In-Reply-To: <50419@nixpkgs.nixlore.dev>
References: <50419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50419#issuecomment-439255902
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Nixops relies on `nixos/lib/build-vms.nix`? I assumed it was internal to Nixpkgs, given it's not, afaik, documented anywhere.

I guess a fix would be to replace `pkgs` by `pkgs ? import ../.. { inherit system config; }`, if we indeed want `build-vms.nix` to be a public interface of Nixpkgs, along with adding a comment warning that this file is public interface and used by nixops :)

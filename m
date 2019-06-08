From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Sat, 08 Jun 2019 19:44:59 +0000
Message-ID: <62832.c500155683@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-500155683
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does support the flag. I guess the following line refers to that:

> In addition, nixos-rebuild accepts various Nix-related flags

----

The issue with defining `nixpkgs` in `configuration.nix` is that by the time we evaluate the expression, we already need to know `NIX_PATH` to be able to use angle bracket paths. We would need to split the config parsing to two stages similarly to what we already do with virtualization options.

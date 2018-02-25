From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker doesn't use apparmor when enabled
Date: Sun, 25 Feb 2018 16:10:41 +0000
Message-ID: <22953.c368321516@nixpkgs.nixlore.dev>
In-Reply-To: <22953@nixpkgs.nixlore.dev>
References: <22953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22953#issuecomment-368321516
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not an expert on this, but, if I understand @joachifm correctly, you cannot use `security.apparmor.profiles` in a **nix** package, because this pragma is a **nixos** config option.

I see two solutions:
1. Nix + Nixos : create the apparmor file in the nix package expression (=what you changed) in the `installPhase` script for example (using `$out/apparmor-profile) and then use this file in nixos (in nixos/modules/virtualisation/docker.nix). This way, even people running nix without nixos may use the apparmor file.
2. Nixos : move the code you wrote in the nixos/modules/virtualisation/docker.nix (in section `###### implementation). This will make the profile available only to nixos users.

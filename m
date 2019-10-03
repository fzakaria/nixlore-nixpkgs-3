From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scilab-bin: error while loading shared library libstdc++.so.6
Date: Thu, 03 Oct 2019 14:19:17 +0000
Message-ID: <70319.c537966350@nixpkgs.nixlore.dev>
In-Reply-To: <70319@nixpkgs.nixlore.dev>
References: <70319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70319#issuecomment-537966350
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expression kinda looks dated to what we accept in nixpkgs
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/math/scilab-bin/default.nix

I think we could see the issue go away when we
* migrate to using `autoPatchelfHook`
* Don't cast phases explicitly
i.e using dontBuild etc. overriding fixupPhase isn't a good idea
* Perhaps adding `stdenv.cc.cc` to `runtimeDependencies` or `systemd.lib` for `autoPatchelfHook`
(IIRC you have to set dontPatchelf for this)

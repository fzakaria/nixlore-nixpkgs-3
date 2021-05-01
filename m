From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Sat, 01 May 2021 03:01:49 +0000
Message-ID: <17162.c830505345@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-830505345
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually copies literally everything from the build directory:

https://github.com/NixOS/nixpkgs/blob/4fb92ef090a6d03743cdc8d3638fce3a4dda9278/pkgs/games/ue4/default.nix#L90

I could just do `patchelf` manually but I'd rather prefer something automatic so that the future maintainers won't have to readjust the paths on every UE4 upgrade. I have noticed that it hasn't yet enabled `autoPatchelfHook`, which I think might be able to sort out the rpath problem.

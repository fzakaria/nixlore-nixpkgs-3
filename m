From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Fri, 21 Apr 2017 09:25:37 +0000
Message-ID: <25057.c296141118@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-296141118
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Domen,

I'm just from trying this out: I forked the nixpkgs-channels repo, adjusted the file in https://github.com/4levels/nixpkgs-channels/blob/nixos-16.09/nixos/modules/system/activation/top-level.nix#L105

and used `-I nixpkgs=https://github.com/4levels/nixpkgs-channels/archive/nixos-16.09.tar.gz` but to no avail :-(

I'm just running `nix-collect-garbage -d` to try if that has an effect since my local nixops call might be reusing the existing derivations..

I verified the contents of the tar.gz archive and the file inside `nixos/modules/system/activation/top-level.nix` is the correct one (with the passAsFile addition).

So either I'm still doing something wrong, or the previous derivation is still in use, or the passAsFile command doesn't seem to help

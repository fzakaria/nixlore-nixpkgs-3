From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completion support in nix-shell
Date: Sun, 04 Nov 2018 12:38:21 +0000
Message-ID: <26031.c435666173@nixpkgs.nixlore.dev>
In-Reply-To: <26031@nixpkgs.nixlore.dev>
References: <26031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26031#issuecomment-435666173
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    for p in ${buildInputs}; do XDG_DATA_DIRS="$XDG_DATA_DIRS:$p/share"; done

This does the trick and uses the lazy loading method of adding bash completions.
You can even run it when the nix-shell is already up, so it's quite flexible.

I suppose we could add this as a default shell hook in stdenv, or possibly in stdenv itself. I can imagine that in rare cases, build scripts use this variable, so it would fix those. I suppose it should be `nativeBuildInputs` in that case though...

On more thing is that we should probably check the existence of `$p/share` before adding it. And `p` should be a local variable.

Perhaps someone who's more familiar with the cross compiling stuff can chip in?

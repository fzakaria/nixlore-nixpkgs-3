From: "tekul" <tekul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "haskellPackages.extend" and "haskellPackages.override" are incompatible
Date: Tue, 02 Jan 2018 13:05:24 +0000
Message-ID: <26561.c354762427@nixpkgs.nixlore.dev>
In-Reply-To: <26561@nixpkgs.nixlore.dev>
References: <26561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26561#issuecomment-354762427
X-GitHub-Login: tekul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this was changed [here](https://github.com/NixOS/nixpkgs/commit/1a1ad1a17dfbe1b4da3a0bb174c6830ac318a3a7#diff-036410e9211b4336186fc613f7200b12L5713) but it's not clear why the changes for this issue were reverted. Is there a reason why `extend` can't be used for defining `haskellPackages`?

I'd been using `extend` after reading about it [in this issue](https://github.com/NixOS/nixpkgs/issues/25887) as a solution for composing overlays. I ran into this problem after updating `nix-unstable` at the end of last year, though I don't understand why it didn't break earlier, since I update quite regularly.

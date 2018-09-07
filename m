From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Factorio downloads fail to login
Date: Fri, 07 Sep 2018 05:12:54 +0000
Message-ID: <46267.c419324855@nixpkgs.nixlore.dev>
In-Reply-To: <46267@nixpkgs.nixlore.dev>
References: <46267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46267#issuecomment-419324855
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doubt fetch.sh can be modified to circumvent the new CAPTCHA. There's a token stored in `.factorio/player-data.json` that is normally used for the mod portal, that could maybe be used, but otherwise we will just have to advise the workaround, which is to download the release manually, then run something like `version=0.16.51; mode=alpha; nix-prefetch-url "file://$HOME/Downloads/factorio_${mode}_x64_${version}.tar.xz" --name factorio_${mode}_x64-${version}.tar.xz` before `nix-build -A factorio`.

I have tried petitioning the devs in the past for sha256 sums in the mod portal, but been more or less ignored. A token-authorized download is something they might be open to adding; I posted a request here:
https://forums.factorio.com/viewtopic.php?f=49&t=62410

From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting the nix store on /nix/ fails but /nix works
Date: Sat, 15 Feb 2020 01:45:16 +0000
Message-ID: <78951.c586540893@nixpkgs.nixlore.dev>
In-Reply-To: <78951@nixpkgs.nixlore.dev>
References: <78951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78951#issuecomment-586540893
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is because of https://github.com/NixOS/systemd/commit/49e323d4d9c7ea5b405bf22aee5ab384d80e88f5

`/nix` is handled specially, in particular, it is not unmounted. But `/nix/` isn't matched, so it gets unmounted, which breaks everything (because everything lives in `/nix/store`).

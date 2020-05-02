From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: refactor pnames and derivations headers
Date: Sat, 02 May 2020 16:40:18 +0000
Message-ID: <86430.c622981031@nixpkgs.nixlore.dev>
In-Reply-To: <86430@nixpkgs.nixlore.dev>
References: <86430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86430#issuecomment-622981031
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that is an argument for having it in `name` but I consider `parseDrvName` a hack (either Nix cares about package versions, and then it should support `version` attribute, or it does not, and versions should be handled only in Nixpkgs and `builtins.parseDrvName` removed, see https://github.com/NixOS/nixos-homepage/issues/306#issuecomment-605781929 for more discussion) so maybe we should not worry about it too much.

Until this issue is resolved, I am uncertain which variant should we promote. Maybe we can side-step it by recommending `2020-03-13-unstable` in versions.

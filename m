From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add discourse package & nixos module
Date: Tue, 23 Apr 2019 19:23:44 +0000
Message-ID: <59981.c485940402@nixpkgs.nixlore.dev>
In-Reply-To: <59981@nixpkgs.nixlore.dev>
References: <59981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59981#issuecomment-485940402
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, here is the packaging of `discourse-2.1.1` I've made in october 2018: https://github.com/ju1m/nixpkgs/commit/ba78e2f3d37e99ea693da3d171c2bf235963e129
The most tricky part was indeed the `mini_racer` build:
https://github.com/ju1m/nixpkgs/blob/ba78e2f3d37e99ea693da3d171c2bf235963e129/pkgs/development/ruby-modules/gem-config/default.nix#L238-L252

I've just checked that it builds against a more recent commit I happen to have locally: https://github.com/ju1m/nixpkgs/commit/ec3e81beafacce0088baf50c116a26460000c012 (01/2019) but it was originally written for `nixos-18.09-small`'s https://github.com/NixOS/nixpkgs/commit/09cbfea2edd8a525f54d96a45c0edc2fe3c94e56 dating back to (11/2018).

Hope this helps.

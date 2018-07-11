From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron stopped to work on nixos-unstable
Date: Wed, 11 Jul 2018 17:05:51 +0000
Message-ID: <43297.c404242721@nixpkgs.nixlore.dev>
In-Reply-To: <43297@nixpkgs.nixlore.dev>
References: <43297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43297#issuecomment-404242721
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the expression, electron gets its rpath from `atomEnv`

https://github.com/NixOS/nixpkgs/blob/629c9011b4e1f2192b19cb06b572a9fa3775a95c/pkgs/development/tools/electron/default.nix#L50

Which was updated to gtk3 in b95b410d43d1432f2dec821dd953ad468557baca. I guess that is the culprit.

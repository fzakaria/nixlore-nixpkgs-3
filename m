From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Questions / issues about cross-compiling
Date: Sat, 14 May 2016 22:45:53 +0000
Message-ID: <15461.c219255769@nixpkgs.nixlore.dev>
In-Reply-To: <15461@nixpkgs.nixlore.dev>
References: <15461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15461#issuecomment-219255769
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, I think the only serious issue is that it is (apparently) not possible to specify different build inputs (all 4 kinds) depending on whether we're cross-compiling. I say this after looking at [makeStdenvCross](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/adapters.nix#L59). The modified `mkDerivation` will work just with the `*buildInputs` that were passed (which cannot possibly be dependent on cross-compiling) and also doesn't seem to account properly for any `*buildInputs` in `crossAttrs`.

From: "paulreimer" <paulreimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Neovim: 0.3.8 -> 0.4.2
Date: Wed, 25 Sep 2019 16:09:37 +0000
Message-ID: <68882.c535095784@nixpkgs.nixlore.dev>
In-Reply-To: <68882@nixpkgs.nixlore.dev>
References: <68882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68882#issuecomment-535095784
X-GitHub-Login: paulreimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried various combinations of looking in `{lua.pkgs.luv}` vs `{lua.pkgs.luv.libluv}`, and using `libluv.dylib`, `luv.dylib`, `luv.so`, `libluv.so` -- they all had the same issue as above.

The only one I've found to work (not ideal, I know) is `{lua.pkgs.luv.libluv}` and `libluv.a`.

It all works fine on Linux (using `{lua.pkgs.luv}` and `luv.so` as in this PR.

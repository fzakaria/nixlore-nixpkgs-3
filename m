From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: fix fusermount: executable file not found
Date: Mon, 17 Jul 2017 00:47:50 +0000
Message-ID: <27437.r50225472@nixpkgs.nixlore.dev>
In-Reply-To: <27437@nixpkgs.nixlore.dev>
References: <27437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27437#pullrequestreview-50225472
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does not the the issue. You have to create a wrapper script using `makeWrapper` in `nativeBuildInputs` and `wrapProgram $out/bin/ipfs --prefix PATH : "${stdenv.lib.makeBinPath [ fusermount ]}"` in `preFixup` hook.

Just grep for wrapProgram for examples. Please test your changes with for instance `nix-shell -I nixpkgs=/path/to/your/nixpkgs --pure -p ipfs`. :)

From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, bintools-wrapper: simply symlink man and info outputs
Date: Wed, 05 Sep 2018 23:17:37 +0000
Message-ID: <46115.c418911751@nixpkgs.nixlore.dev>
In-Reply-To: <46115@nixpkgs.nixlore.dev>
References: <46115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46115#issuecomment-418911751
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intermediate stages didn't propagateDoc before, now they do. Since symlinking outputs costs nothing (actual nothing, nix will just refer to the original outPath if you produce a symlink as an output) it makes no difference, and this way stdenv bootstrapping logic becomes a bit simpler.

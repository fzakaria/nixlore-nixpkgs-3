From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack --nix" can't link postgresql-simple in recent versions of Nixpkgs
Date: Thu, 15 Sep 2016 11:13:52 +0000
Message-ID: <17575.c247300548@nixpkgs.nixlore.dev>
In-Reply-To: <17575@nixpkgs.nixlore.dev>
References: <17575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17575#issuecomment-247300548
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference, I think the issue is that for libpq we have `librarySystemDepends = [ postgresql ]` but after the output split that should be `librarySystemDepends = [ postgresql.lib ]`.

Maybe we should fix this via `overrideCabal` in `configuration-common.nix` ?

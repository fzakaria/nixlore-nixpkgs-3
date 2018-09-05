From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils and gcc manpages hidden by wrappers
Date: Wed, 05 Sep 2018 19:49:13 +0000
Message-ID: <43547.c418858804@nixpkgs.nixlore.dev>
In-Reply-To: <43547@nixpkgs.nixlore.dev>
References: <43547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43547#issuecomment-418858804
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without the symlinking change that module can't do its thing for `environment.systemPackages = [ binutils gcc ];`

Correction. I checked and `buildEnv` does handle this indirection properly, so this argument is moot.

So, I only have the following pros of symlinking left:

- simpler,
- uses 4 inodes less (two intermediate directories x2 for man and info),
- direct references like "export MANPATH=${stdenv.cc.man}/share/man" simply work (which, I think, @Ericson2314 meant in the above).

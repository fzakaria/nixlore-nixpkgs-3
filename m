From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxnet: use openblas, fix build
Date: Wed, 06 May 2020 19:29:29 +0000
Message-ID: <87118.c624844567@nixpkgs.nixlore.dev>
In-Reply-To: <87118@nixpkgs.nixlore.dev>
References: <87118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87118#issuecomment-624844567
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, the current setup is a little clunky, though I'm not sure `symlinkJoin` would cover it: IIRC we need the actual package to be in `buildInputs`, so that setupHooks for doing things like adding to `PKG_CONFIG_PATH` and the CMake search path work.

@matthewbauer anything you think we should change here?

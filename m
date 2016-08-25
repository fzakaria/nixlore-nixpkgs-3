From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Thu, 25 Aug 2016 23:20:18 +0000
Message-ID: <11484.c242576764@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-242576764
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAI can prove, toposorting should push `/` to the top of the list in
all the situations I can think of, since everything should be mounted
somewhere under `/` and `fsBefore` compares on `mountPoint`s.

Yep, I meant "irrelevant [to the current discussion] reasons" and didn't
even think that out of context that could be read as derogatory. Sorry
about that.

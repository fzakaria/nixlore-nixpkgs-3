From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulp node package breaks with error about asyncWrite.
Date: Mon, 14 May 2018 15:14:56 +0000
Message-ID: <40406.c388854069@nixpkgs.nixlore.dev>
In-Reply-To: <40406@nixpkgs.nixlore.dev>
References: <40406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40406#issuecomment-388854069
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@seanparsons Just checked it myself, and I'm having the same error. I guess the "flattening algorithm" is the culprit -- when I use the development version of `node2nix` with the `--no-flatten` parameter, it seems to work.

I guess the wrong (outdated) version of the readable-stream package is used for some reason. I need to investigate this.

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: texlab
Date: Fri, 08 Nov 2019 18:15:41 +0000
Message-ID: <67934.c551934724@nixpkgs.nixlore.dev>
In-Reply-To: <67934@nixpkgs.nixlore.dev>
References: <67934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67934#issuecomment-551934724
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to come up with a solution to a similar issue with `gotify-server` in https://github.com/NixOS/nixpkgs/pull/70441 where technically a separate ("private") package which consisted of a `node_modules` directory was needed for the build to work inside the sandbox.

A similar workaround is needed here, but with [node2nix](https://github.com/svanderburg/node2nix).

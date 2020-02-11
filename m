From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: v0.9.5.1 -> v0.10.3; adjust build process
Date: Tue, 11 Feb 2020 10:08:13 +0000
Message-ID: <77738.c584559809@nixpkgs.nixlore.dev>
In-Reply-To: <77738@nixpkgs.nixlore.dev>
References: <77738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77738#issuecomment-584559809
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam Thanks for your work on this. Please instruct me if I'm doing something wrong handling this PR. I just rebased on master and cherry picked your commits.

Something doesn't seem right about the addition of `compat53` in the Lua module list. That module is a collection of shims to add Lua 5.3 features to 5.2 and 5.1. Both the configure process and the runtime should know it is not needed in this  case.

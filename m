From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: fix cross-compilation
Date: Thu, 20 Dec 2018 14:09:49 +0000
Message-ID: <52481.c449010940@nixpkgs.nixlore.dev>
In-Reply-To: <52481@nixpkgs.nixlore.dev>
References: <52481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52481#issuecomment-449010940
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except for the cpython build, people should use always use `buildPackages.python37.interpreter` at build time and `python37.interpreter` when they refer to runtime i.e. in shebangs. For pythonPackages I think we should have an alias called pythonForBuild that refers to `buildPackages.$python` of the current python version.

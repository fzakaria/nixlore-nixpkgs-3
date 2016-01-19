From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activation-script module: add environment.usrbinenv option
Date: Tue, 19 Jan 2016 18:25:10 +0000
Message-ID: <12481.c172941750@nixpkgs.nixlore.dev>
In-Reply-To: <12481@nixpkgs.nixlore.dev>
References: <12481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12481#issuecomment-172941750
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm not very enthusiastic about this kind of option. (That's probably also why I hid the `binsh` option.) I mean, it just leads to needless incompatibility between NixOS systems. For instance, a script that works on one system might break on another because the user thought it was a great idea to make /usr/bin/env something else. Then we'll need test cases for different /usr/bin/env implementations, etc.

NixOS uses coreutils everywhere so IMHO there is no reason not to use it for `/usr/bin/env`.

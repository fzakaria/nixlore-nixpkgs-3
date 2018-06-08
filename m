From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: explain assert condition -> package != null;
Date: Fri, 08 Jun 2018 00:28:51 +0000
Message-ID: <41650.c395607592@nixpkgs.nixlore.dev>
In-Reply-To: <41650@nixpkgs.nixlore.dev>
References: <41650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41650#issuecomment-395607592
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`->` is not a syntax for assert, it is a generic boolean function, like `&&` and `||`: https://nixos.org/nix/manual/#sec-language-operators. `e1 -> e2` is equivalent to `!e1 || e2`.

`assert e1; e2` is an expression those value is `e2` if `e1` is true, and which aborts evaluation if `e1` is false. `assert e1 -> e2; e3` is an expression those value is `e3` if `e1 -> e2` is true, and which aborts evaluation if `e1 -> e2` is false. (Since `->` is a boolean function, `e2` has to be a boolean value in this example, otherwise evaluation aborts with a type error.)

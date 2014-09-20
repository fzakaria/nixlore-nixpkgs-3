From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes coq-8.3: requires OCaml 3.12 and lablgtk 2.14
Date: Sat, 20 Sep 2014 08:16:13 +0000
Message-ID: <4133.c56260646@nixpkgs.nixlore.dev>
In-Reply-To: <4133@nixpkgs.nixlore.dev>
References: <4133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4133#issuecomment-56260646
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thanks for your comment. Indeed the rule is complex. Here is the problem.

ocamlPackages holds a bunch of derivations parameterized by the OCaml compiler to use. Most of those derivations are libraries, with dependencies to other libraries. Then there are two objectives: keep all libraries up to date and “keep several major releases of an application that differ significantly in functionality” (http://nixos.org/nixpkgs/manual/#sec-versioning). But for some libraries, the last version does not work with previous versions of the compiler. So this rule embeds knowledge like “this is the last version of the library that work with the given compiler”.

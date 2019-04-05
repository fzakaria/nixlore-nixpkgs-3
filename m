From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove nodejs-6_x which is about to enter EOL
Date: Fri, 05 Apr 2019 23:34:20 +0000
Message-ID: <58976.c480452265@nixpkgs.nixlore.dev>
In-Reply-To: <58976@nixpkgs.nixlore.dev>
References: <58976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58976#issuecomment-480452265
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it seems as it's not possible to regenerate the `codimd` package set in its current state as `node2nix` fails to resolve some dependencies. I hope that I can fix that this weekend, however `codimd` is certainly not a blocker for 19.03, so I'd suggest that we mark `codimd` as broken here and backport the fix for `codimd` as soon as it's ready :)

EDIT: it seems as there's a problem with the `js-sequence-diagram` (see https://www.npmjs.com/package/js-sequence-diagrams, https://github.com/bramp/js-sequence-diagrams/issues/212). I'll check if there's an upstream fix tomorrow and/or package this manually (as done with `CodeMirror`) if needed.

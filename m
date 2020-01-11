From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: fix more warning related to loaOf deprecation
Date: Sat, 11 Jan 2020 10:34:00 +0000
Message-ID: <77501.c573304498@nixpkgs.nixlore.dev>
In-Reply-To: <77501@nixpkgs.nixlore.dev>
References: <77501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77501#issuecomment-573304498
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not? It won't hurt.

The matching logic will become more complicated than just `attrNames.${option}`.

> rycee mentioned they were using `loaOf` but never reply when I asked if home-manager could define and use its own `loaOf` type.

IMHO it would make sense to have home-manager follow the same idioms as NixOS module tree – their options are equivalent to `environment.etc`. So deprecate the list style definitions for now, and switch to `types.attrsOf` after 19.03 branch-off.

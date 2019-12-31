From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] stdenv.mkDerivation: add support for env attrset
Date: Tue, 31 Dec 2019 11:13:15 +0000
Message-ID: <76732.c569911804@nixpkgs.nixlore.dev>
In-Reply-To: <76732@nixpkgs.nixlore.dev>
References: <76732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76732#issuecomment-569911804
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it is not that backwards compatible after all. Derivations are both freely coercible into strings and attrsets and using it that way is pretty common in ruby land:

https://github.com/NixOS/nixpkgs/blob/ced5f4fe34fe1ce9dc18541fd8c4d3ddc7d3b43e/pkgs/development/tools/ronn/default.nix#L7-L10

Let’s try ignoring derivations for that.

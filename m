From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Declare several versions of OCamlformat
Date: Mon, 25 May 2020 14:35:42 +0000
Message-ID: <88799.r417751041@nixpkgs.nixlore.dev>
In-Reply-To: <88799@nixpkgs.nixlore.dev>
References: <88799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799#pullrequestreview-417751041
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I agree with the motivation for this change, but please do not create such duplication. Instead, you should take a version number as argument and load the right source location depending on this. In the current setup, it is impossible to see quickly the differences between the derivations beyond the source location. It is also impossible to properly track the history of a package and it creates a higher risk of introducing inconsistencies (e.g. by fixing the latest version only). In other words, let's not take example on the mess that opam repositories are.

As an example, you can look at what the Coq derivation does: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/logic/coq/default.nix

From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.contribs.zorn-lemmas: 8.6.0 -> 8.8.0
Date: Sat, 02 Mar 2019 17:34:52 +0000
Message-ID: <56588.c468941746@nixpkgs.nixlore.dev>
In-Reply-To: <56588@nixpkgs.nixlore.dev>
References: <56588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56588#issuecomment-468941746
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now tested with Coq 8.6 -> 8.9. However, the version number is fake because no version compatible with Coq 8.9 has been tagged yet. So maybe we should wait on this before merging.

BTW, I think the `contribs` attribute set should be reexported as part of `coqPackages` as I did when introducing the `janeStreet` attribute set in `ocamlPackages` (see https://github.com/NixOS/nixpkgs/pull/25658/files#diff-10ffb37397df96f7c25aff8aaecefd78R876). WDYT @vbgl? That being said, contribs that are kept up-to-date with recent Coq versions are slowly being moved to coq-community (which also includes packages that were not contribs previously) so maybe we should just split these packages out of the `contribs` attribute set one by one.

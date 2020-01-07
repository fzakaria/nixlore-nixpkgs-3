From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt_ppx: use independent source from lwt
Date: Tue, 07 Jan 2020 21:24:34 +0000
Message-ID: <77182.r339516370@nixpkgs.nixlore.dev>
In-Reply-To: <77182@nixpkgs.nixlore.dev>
References: <77182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77182#pullrequestreview-339516370
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for finding out and fixing this!

To me this shows one of the limitation of using monorepos (which can be a great choice anyway for many other reasons). In particular, it is a bit frustrating that the tarball URL must hardcode another version number, different from the one of `lwt_ppx`. @aantron As the package maintainer, you are fully entitled to proceed the way you wish, but what about using tags which contain the name of the package being released (such as `lwt-4.4.0` and `lwt_ppx-1.2.4`)? Given that two tags can point to the same commit, it wouldn't even prevent releasing two packages at once, but would make updating to the new version of `lwt_ppx` straightforward. Finally, regarding the fact that the archive contains sources of unrelated packages, wouldn't generating a dune-release tarball allow shipping only the relevant code (I'm not sure as I've never used dune-release myself)?

Reviewed-by: Zimmi48 <Zimmi48@users.noreply.github.com>

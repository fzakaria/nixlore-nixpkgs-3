From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt_ppx: fix dependency propagation
Date: Mon, 25 Nov 2019 10:14:17 +0000
Message-ID: <73401.c558085646@nixpkgs.nixlore.dev>
In-Reply-To: <73401@nixpkgs.nixlore.dev>
References: <73401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73401#issuecomment-558085646
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dune 2.0 introduces the following:

>Add support for dependencies that are re-exported. Such dependencies are marked with `re_export` and will be automatically provided to users of a library (ocaml/dune#2605, @rgrinberg)

It looks like this could be the solution followed by package authors in the future. We could stop propagating libraries ourselves and consider it an upstream bug when a package fails because of a missing transitive dependency.

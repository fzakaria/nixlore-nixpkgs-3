From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 08:19:54 +0000
Message-ID: <20090.c258084386@nixpkgs.nixlore.dev>
In-Reply-To: <20090@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#issuecomment-258084386
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `installPhase` of `ptime` is not correct yet: you need to move or symlink the `$out/lib/ptime` directory to `$out/lib/ocaml/${ocaml.version}/site-lib`; otherwise, you won’t be able to use that package (at least, `ocamlfind` won’t find it).

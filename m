From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackage.cohttp: 2.0.0 -> 2.1.3
Date: Fri, 23 Aug 2019 14:05:23 +0000
Message-ID: <67218.c524328401@nixpkgs.nixlore.dev>
In-Reply-To: <67218@nixpkgs.nixlore.dev>
References: <67218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67218#issuecomment-524328401
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see what is wrong. The definition of `cohttp` is dependent on the version of ocaml and in the case where the ocaml version is greater than or equal to `4.03` it used `cohttp_p4`, which doesn't depend on `uri`, but rather depends on `uri_p4`.

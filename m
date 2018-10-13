From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-ergo: 1.30->2.2.0, ocplib-simplex: 0.3->0.4
Date: Sat, 13 Oct 2018 13:58:16 +0000
Message-ID: <48175.c429544202@nixpkgs.nixlore.dev>
In-Reply-To: <48175@nixpkgs.nixlore.dev>
References: <48175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48175#issuecomment-429544202
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m convinced. Let’s acknowledge that Alt-Ergo is no longer free.

Can you please remove the overriding of `ocamlPackages` when calling the alt-ergo package in `all-packages.nix`? I think `num` is also missing from its build-inputs.

Also, what is the purpose of the patch? It seems enough to set `installFlags = "LIBDIR=$(OCAMLFIND_DESTDIR)";`.

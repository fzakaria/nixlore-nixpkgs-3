From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-modules: fix naming: "_" -> "-"
Date: Wed, 02 Sep 2015 10:52:13 +0000
Message-ID: <8705.c137028200@nixpkgs.nixlore.dev>
In-Reply-To: <8705@nixpkgs.nixlore.dev>
References: <8705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8705#issuecomment-137028200
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What trouble have you run into?

Uniform naming scheme suggestion: keep the name of the library, so that you can use the same identifier in your `default.nix` and in your `.merlin` files (for instance); and the same identifier in your `nix-shell` and `ocamlfind` invocations. Therefore: `type_conv` and `asn1-combinators`. You’ll need more rules when there are several versions of one library and several libraries with the same name (e.g., `deriving`).

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: adopt installShellFiles
Date: Mon, 09 Sep 2019 09:29:14 +0000
Message-ID: <68329.c529382286@nixpkgs.nixlore.dev>
In-Reply-To: <68329@nixpkgs.nixlore.dev>
References: <68329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68329#issuecomment-529382286
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyball thanks!

> Declaring the "man" output is basically just because why not. I'm not sure what practical benefit to using a separate "man" output is, but as long as it's there, we may as well use it. nix-env will install manpages by default these days so this shouldn't affect end users.

I figured that the explanation from the Nix manual (https://nixos.org/nix/manual/#ssec-derivation) is fairly helpful:

> The optional attribute outputs specifies a list of symbolic outputs of the derivation. By default, a derivation produces a single output path, denoted as out. However, derivations can produce multiple output paths. This is useful because it allows outputs to be downloaded or garbage-collected separately. For instance, imagine a library package that provides a dynamic library, header files, and documentation. A program that links against the library doesn’t need the header files and documentation at runtime, and it doesn’t need the documentation at build time. Thus, the library package could specify:

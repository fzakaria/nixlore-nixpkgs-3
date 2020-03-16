From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unison: fix build with ocamlPackages_4_09
Date: Mon, 16 Mar 2020 11:25:47 +0000
Message-ID: <82619.c599484338@nixpkgs.nixlore.dev>
In-Reply-To: <82619@nixpkgs.nixlore.dev>
References: <82619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82619#issuecomment-599484338
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally speaking, packages in `nixpkgs` can easily be overridden. For instance, here is how to change the version of OCaml used for building `unison`:

~~~
unison.override { ocamlPackages = ocaml-ng.ocamlPackages_4_02; }
~~~

The patches that you add in this PR fix the build of unison with all versions of OCaml between 4.06 and 4.09 (included). Therefore, I don’t see a good reason to choose a different default version of OCaml than in the rest of `nixpkgs`.

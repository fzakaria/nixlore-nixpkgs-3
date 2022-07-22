From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add installed tests
Date: Fri, 22 Jul 2022 12:05:42 +0000
Message-ID: <34987.c1192503998@nixpkgs.nixlore.dev>
In-Reply-To: <34987@nixpkgs.nixlore.dev>
References: <34987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34987#issuecomment-1192503998
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willbush Hi. It will depend on your experience and vary from package to package. For libraries that are mostly self-contained, it may be as simple as adding the [tested package](https://github.com/NixOS/nixpkgs/blob/75feaefc59ead1d5ecf5f993050c0d52c08cb9ce/nixos/tests/installed-tests/graphene.nix#L4) and making sure the installed test files are installed by the package (usually there will be an configure option, though sometimes it is broken because upstreams do not regularly run installed tests). Sometimes there are [paths that need to be patched](https://github.com/NixOS/nixpkgs/blob/75feaefc59ead1d5ecf5f993050c0d52c08cb9ce/pkgs/os-specific/linux/firmware/fwupd/default.nix#L264-L265) or [extra dependencies to be added](https://github.com/NixOS/nixpkgs/blob/75feaefc59ead1d5ecf5f993050c0d52c08cb9ce/pkgs/tools/misc/ostree/default.nix#L102-L104), just like with any other Nix packaging. With extra dependencies, it might be nice to move the installed tests into a separate output.

Here are recent commits introducing installed tests to geocode-glib as another example: https://github.com/NixOS/nixpkgs/commit/fb2877c36f3e2a6de74dce7310160d9673a4a48f https://github.com/NixOS/nixpkgs/commit/6a7da5b520eba152f200cd761e4d90e6aa404af5

`json-glib`, `pango`, `libsoup`, `gtksourceview`, `evolution-data-server`, `evolution`, `tracker`, `gvfs`, `tracker-miners` are the more consequential packages where tests might be useful (ordered roughly by the estimated complexity of getting the tests running, easiest first).

Feel free to ping me on Matrix or Discourse if you have more specific questions.

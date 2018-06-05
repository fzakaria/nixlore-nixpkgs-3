From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Tue, 05 Jun 2018 17:05:07 +0000
Message-ID: <41365.c394786610@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-394786610
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix does not have any concept of runtime dependencies. Applications are supposed to remember the absolute paths of their dependencies during build and use them at runtime. For example, for C programs, linker adds the paths to the used libraries to the _rpath_ field.

Sometimes, the build does not remember the paths (especially with dynamic plugins like GStreamer or scripting languages); in those cases, we need to either patch the program ([example](https://github.com/NixOS/nixpkgs/pull/36410/files#diff-f54a2f148a9a7d83e696953e377ab816R10)), or wrap it (see the whole [wrapGAppsHook](https://github.com/NixOS/nixpkgs/issues/16285) business).

The only thing Nix takes care of is detecting all store paths the package references (basically by `grep`ing, the resulting tree of packages is called the _runtime closure_) and making sure when the package is in the store, all of its dependencies are too.

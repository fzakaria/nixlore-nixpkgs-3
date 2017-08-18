From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-extensions: init at 1.10.2
Date: Fri, 18 Aug 2017 15:36:30 +0000
Message-ID: <28177.c323386976@nixpkgs.nixlore.dev>
In-Reply-To: <28177@nixpkgs.nixlore.dev>
References: <28177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28177#issuecomment-323386976
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new version should be closer to what was suggested. Patching the extension's unpacked files is now possible, there now is a `vscode-extensions` set of default extension with a single inhabitant. A `vscode-util` namespace exposes some utility functions: `fetchVsixFromVscodeMarketplace`, `buildVscodeExtension`, `buildVscodeMarketplaceExtension` and `extensionsFromVscodeMarketplace` which should provide user with maximal flexibility.

The dependencies problem has not yet been addressed. Extensions such as:

~~~
          {
            name = "cpptools";
            publisher = "ms-vscode";
            version = "0.12.3";
            sha256 = "1dcqy54n1w29xhbvxscd41hdrbdwar6g12zx02f6kh2f1kw34z5z";
          }
~~~

will require some work as suggest the output on loading vscode:

~~~
Downloading package 'C/C++ language components (Linux)' (7250 KB) .................... Done!
Downloading package 'ClangFormat (Linux)' (770 KB) .................... Done!
Downloading package 'Mono Framework Assemblies' (4751 KB) .................... Done!
Downloading package 'Mono Runtime (Linux / x86_64)' (1450 KB) .................... Done!
~~~

also, there would be adaptations required if one was to fetch the extension from a github repository.

The concise notation for fetching extensions from vscode marketplace should support most derivation attributes in addition to `name`, `publisher`, `version`, `sha256`.

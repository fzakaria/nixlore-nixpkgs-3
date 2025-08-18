From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Mon, 18 Aug 2025 17:39:04 +0000
Message-ID: <61575.c3197841141@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3197841141
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More concretely, I'm thinking:
>
> * Build all packages with static and dynamic libraries.
> * Either put all `.a` in the -dev output or create an entirely separate output for these.
> * Have a `.static` passthru on each package which builds _this package_ with static linking.
> * When you use `.static` you'd still use the same, already-built dependencies, just different outputs of these.
>
> TLDR: Instead of `pkgsStatic` have `<pkg>.static`.

Middler‐ground proposal: just add these outputs or `withStatic` flags manually, like we already have throughout the tree, for the libraries that motivate use of `pkgsStatic` within Nixpkgs? Then ban `pkgsStatic` inside Nixpkgs and leave it for end users only.

Also, I think we would still want a way to adjust the default for linking executables for end users, so that you can build entire static systems. (Otherwise e.g. you would get dynamic executables selected by downstream packages setting up wrapper paths, even if you add `.static` to executables.)

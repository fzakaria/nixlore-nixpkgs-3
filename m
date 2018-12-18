From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 18 Dec 2018 22:39:33 +0000
Message-ID: <44086.c448398609@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-448398609
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My rationale for providing `paperless.withConfig` in `nixpkgs` is the following:
Paperless is barely usable in it's raw state. It's primarily meant to be run in a Docker container and the included Dockerfile contains all the setup helpers that I've recreated in `withConfig`. (The Arch AUR package has a similar approach.)
Due to Paperless' complex dependencies and the impure nature of Docker, we get occasional bug reports from self-building Docker users that are related to subtle package incompatibilities. These are mostly non-reproducible and only solved by a rebuild of the container.
Nix could truly shine here and a convenient `pkgs.paperless` would be a great way to introduce new folks to nix.

I agree that the config helper should be separated from the core package. Would it be okay if I'd put it in a `wrapper.nix`?

> Sorry it's taking me so long to review this.

No problem. I understand that these long PRs have to take a back seat sometimes.
Thanks for all your contributions to nixpkgs!

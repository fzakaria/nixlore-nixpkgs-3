From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document pinning nixpkgs in manual
Date: Mon, 07 Aug 2017 12:32:29 +0000
Message-ID: <27994.c320650962@nixpkgs.nixlore.dev>
In-Reply-To: <27994@nixpkgs.nixlore.dev>
References: <27994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27994#issuecomment-320650962
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles `fetchFromGitHub` uses IFD, which then doesn't display all packages to be built upfront. So you first need to build `pkgs.fetchFromGithub` using the current NIX_PATH and then you can import further on with the new set.

`fetchTarball` is a builtin, but it has a drawback that you can't use it with Hydra and need to pass it as an input (what why I usually accept `pkgs` input that is `fetchTarball` by default.

From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell uses hobbled bash in user PATH
Date: Wed, 07 Jun 2017 09:29:14 +0000
Message-ID: <26427.c306741933@nixpkgs.nixlore.dev>
In-Reply-To: <26427@nixpkgs.nixlore.dev>
References: <26427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26427#issuecomment-306741933
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` does not use `bash` from `build-sandbox-paths`. It uses $NIX_BUILD_SHELL from the caller's environment if set, and `bash` from $PATH otherwise. (That's $PATH from the caller's environment, unless the derivation has a `PATH` attribute, but that's rare.) So if the bash in your environment is an interactive bash, then that's what you should get.

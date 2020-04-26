From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Sun, 26 Apr 2020 10:21:30 +0000
Message-ID: <85933.c619524262@nixpkgs.nixlore.dev>
In-Reply-To: <85933@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#issuecomment-619524262
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm strongly against duplicating the current module under a new podman-containers module as this would be pretty much a carbon-copy of the current module

Luckily nix is a language and we  can abstract these things no?

I really would like to avoid breaking compatibility for the sake of breaking it. If this PR is merged I would imagine something like this:

Oci-container module has indeed some kind of backend parameter that's either podman, docker or others.

There is a mkRenameModuleOption or equivalent that translates the old `docker-containers` module option to the new one and emits an optional warning about deprecation whilst setting the backend parameter to docker

~~Renaming a module without any form of depreciation or `mkRenameModule`  sounds like a bad idea to me as it just breaks people's existing configs without any good reason. And also doesn't guide the user to do the right thing when `nixos-rebuild switch`'ing~~

~~Even if we do not want to have docker support Al all anymore (I don't see why we would make that choice given podman and docker have identical CLIs) we should give people a way to figure out from the evaluation error or warning how to migrate (or not)~~

_edit: I see you already had a rename in place, however it would be nice to have a `makeChangeOptionModule` instead. I'll clarify below_

.

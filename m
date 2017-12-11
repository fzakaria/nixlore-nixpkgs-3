From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multilib-capable clang, multilib tests
Date: Mon, 11 Dec 2017 01:21:41 +0000
Message-ID: <32215.c350600045@nixpkgs.nixlore.dev>
In-Reply-To: <32215@nixpkgs.nixlore.dev>
References: <32215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32215#issuecomment-350600045
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix prints a warning about `pkgs.clang_multi` when invoked as `nix-env -f . -qa --meta --xml >/dev/null` both on the current staging and on 9d8f9b2e531bf95a700a949d879927fb6996ffc9 in this PR:
```
derivation ‘clang-wrapper-4.0.1’ has invalid meta attribute ‘override’
derivation ‘clang-wrapper-4.0.1’ has invalid meta attribute ‘overrideDerivation’
```
I don't know the source of the new attributes and how to fix this.
/cc @vcunat, @Ericson2314

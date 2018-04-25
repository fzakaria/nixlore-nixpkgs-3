From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: disable `doCheck` and `doInstallCheck` where it fails
Date: Wed, 25 Apr 2018 11:27:42 +0000
Message-ID: <39463.c384253996@nixpkgs.nixlore.dev>
In-Reply-To: <39463@nixpkgs.nixlore.dev>
References: <39463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39463#issuecomment-384253996
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This PR is maybe a third of all the changes. And even then I didn't try to recompile every single thing, so there are going to be errors even after (and if) the whole patchset is merged.

I think breakage level below the breakage of an allegedely minor bump in a highly-used library should be considered acceptable — obviously, as a proponent of tristates I say that the current PR is useful regardless of the eventual default value of doCheck.

>In the perfect world `mkDerivation` would normalize shell scripts that that would be a noop too :)

At that point we have to just go full-Guix-style with a language for builders. I mean, the builder text is accessible to the build, so technically it is possible to copy it to $out…

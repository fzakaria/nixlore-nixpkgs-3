From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-derivation: install all outputs
Date: Sun, 29 Jul 2018 23:40:32 +0000
Message-ID: <44168.c408714339@nixpkgs.nixlore.dev>
In-Reply-To: <44168@nixpkgs.nixlore.dev>
References: <44168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44168#issuecomment-408714339
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we need to do this without any changes to nix-env we could perhaps retcon outputsToInstall to make it only apply to nix-env (i.e. replace all other usages of that in nixpkgs with say, propagatedUserEnvPackages except the one in mk-derivation that sets it).

s/propagatedUserEnvPackages/propagatedUserEnvPkgs/

The only usage I found was in buildenv.pl. I would be interested in whether there are any others. Do you think it makes sense to leave the outputsToInstall uses in packages the same?

> But #44168 (comment) is still more preferable.

It's definitely preferable, but could take a long time. The goal for me is to find some solution for #24717 before 18.09 release. If someone wants to step up and create a PR to Nix to use a custom buildEnv, that would be great but I am not counting on it.

Because @vcunat is assigned #24717, I kind of want to see what he thinks of this PR. After the update to have buildEnv calculate outputsToInstall itself, I am hoping it addresses some concerns. This whole thing has been an outstanding issue for too long IMO. I definitely get that things like ```dev``` don't really belong in the profile, but it doesn't seem to hurt too much either if they are (in fact they are downloaded anyway).

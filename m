From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 21 Jul 2019 07:30:15 +0000
Message-ID: <60788.c513530761@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-513530761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i played around with this myself today, and i believe it needs quite a few modifications before it's actually usable:
> 
> * the nginx config that comes with it does not use `recommendedProxySettings`, which is required so that mastodon won't just continually redirect to https://127.0.0.1
> * additionally, nginx needs to have SSL, as recent versions of mastodon do not support http in production.
> * it's not clear that you will need to set up postgresql separately
> * by default it uses postgresql via a local ip instead of the unix socket, which requires that a password be set
> * it does not set up the database for you and there is no indication that you will have to set up the database yourself
> * a lot of options are required to use the service at all, which are not actually necessary - we can make .env settings optional.
> * putting each secret in a separate file is very confusing, especially since they are all lumped into a single file afterwards anyway
> * when changing one of the secret variables, the secrets file was not regenerated. i couldn't figure out how to get it to regenerate, and ended up having to edit the secrets file manually
> * i set it up with my personal fork of mastodon, which ended up being a real pain to figure out how to update dependencies. having to include both the `package.json` and `yarn.lock` as well as generate `yarn.nix` and `gemset.nix` was a nightmare, especially since i didn't know i had to apply `mastodon-nix.patch` before using `bundix` and `yarn2nix` to generate those files. needs better workflow and documentation.

On updating to a new version or using a forked version, I think we might be able to upstream some of our changes if upstream allows it. Also note that some of the features in the nix tooling are not merged yet (https://github.com/moretea/yarn2nix/pull/100, https://github.com/manveru/bundix/pull/48), which makes it difficult to generate yarn.nix and gemset.nix.

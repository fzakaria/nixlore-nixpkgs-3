From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jruby: changes to make it possible to use in development environment
Date: Wed, 19 Jul 2017 06:40:11 +0000
Message-ID: <27273.c316287636@nixpkgs.nixlore.dev>
In-Reply-To: <27273@nixpkgs.nixlore.dev>
References: <27273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27273#issuecomment-316287636
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm, I've just pushed up a revised set of changes.  Differences are:

- version bump no longer present, as it has already happened via another PR;
- added the `passthru` attribute, including the libDir as per your suggestion;
- changed the gem/lib folders to use the `version.libDir` logic from `ruby-version.nix`, inline with what bundler does;
- added a `devEnv` attribute to passthru, like the one in the MRI package.  This is accomplished by putting the derivation into a `let` clause, and using `overrideAttrs`.

Happy to make any further changes as required.

From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rails: init at 6.0.1
Date: Thu, 12 Dec 2019 01:17:27 +0000
Message-ID: <74925.c564805917@nixpkgs.nixlore.dev>
In-Reply-To: <74925@nixpkgs.nixlore.dev>
References: <74925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74925#issuecomment-564805917
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Ruby package we understand any Ruby program which hasn't been packed as a gem by its developers

IIUC `bundlerApp` is meant to be used in applications (provides an executable), and rarely is `require`d, `chef` is a good example.
> For example, rubocop is a gem, and it appears twice in nixpkgs 

keep in mind that ` ruby.withPackages` was just recently introduced [last september](https://github.com/NixOS/nixpkgs/pull/61114), and the regular `rubocop` has been there way before.
IMHO we should remove the regular `rubocop`, with the [recent extensions split](https://github.com/rubocop-hq/rubocop/blob/cc7e221b0e4723a75b59c4bd725a5555a13068dd/manual/extensions.md) it became less useful to keep as a single executable.

>I think it's extremely problematic to depend on all gem maintainers keeping its dependencies updated in order to provide updated ruby packages for nix. WDYT?

Agree, this is a general issue when maintaining packagesets in nixpkgs, in {python,haskell}-packages we have to keep only one version of each package.
I use `bundlerEnv` to work with rails at work, and tbh I'm not sure if would be useful to add rails as regular expression to nixpkgs.

cc: @manveru would you mind shedding some light on this?

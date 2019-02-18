From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/icingaweb2: Init the module
Date: Mon, 18 Feb 2019 02:48:17 +0000
Message-ID: <55957.c464561483@nixpkgs.nixlore.dev>
In-Reply-To: <55957@nixpkgs.nixlore.dev>
References: <55957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55957#issuecomment-464561483
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm That was a bit fast of a merge imo, such big changes warrant a bigger window for discussion, 1 hour is not enough

I'm not a fan of having huge number of options. See what I did in https://github.com/NixOS/nixpkgs/pull/45470 instead, which has multiple advantages (and some disadvantages) to this way. Advantages:
- Much simpler to implement, less code
- A single option doesn't clutter the docs
- Doesn't decrease evaluation time by much, evaluation time after all is linear in the number of available options
- When upstream adds/removes/changes certain config values, there's no need to update the NixOS module

Disadvantages:
- Can't type check every single value, but this can be fixed by running the config file through the package while building (needs a "check config" mode for the package though)

(This is similar to just a string based option, but that wouldn't support proper merging behavior and have no guaranteed syntax correctness.)
